<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_set_cookie_params(['httponly' => true, 'secure' => !empty($_SERVER['HTTPS']), 'samesite' => 'Lax']);
    session_start();
}
require_once __DIR__ . '/db.php';
function e(?string $value): string { return htmlspecialchars($value ?? '', ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
function logged_in(): bool { return isset($_SESSION['user_id']); }
function require_auth(): void { if (!logged_in()) { flash('info', 'Connectez-vous pour accéder aux bourses.'); header('Location: ' . BASE_URL . '/auth.php'); exit; } }
function csrf_token(): string { if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function verify_csrf(): void { if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) { http_response_code(419); exit('Session expirée. Rechargez la page et réessayez.'); } }
function flash(string $type, string $message): void { $_SESSION['flash'] = ['type'=>$type, 'message'=>$message]; }
function take_flash(): ?array { $f = $_SESSION['flash'] ?? null; unset($_SESSION['flash']); return $f; }
function redirect(string $path): never { header('Location: ' . BASE_URL . '/' . ltrim($path, '/')); exit; }
function current_user(): ?array {
    if (!logged_in()) return null;
    $q = db()->prepare('SELECT id, first_name, last_name, email FROM users WHERE id = ?'); $q->execute([$_SESSION['user_id']]);
    return $q->fetch() ?: null;
}
function page_header(string $title): void { $flash = take_flash(); ?>
<!doctype html><html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title><?= e($title) ?> | Bourse_Link</title><link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin><link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="<?= BASE_URL ?>/assets/style.css"><link rel="stylesheet" href="<?= BASE_URL ?>/assets/app.css"></head><body class="inner-page"><header class="topbar"><a class="brand" href="<?= BASE_URL ?>/index.php"><span class="brand-mark">B</span><span>Bourse<span>Link</span></span></a><nav class="main-nav"><a href="<?= BASE_URL ?>/index.php">Accueil</a><?php if (logged_in()): ?><a href="<?= BASE_URL ?>/scholarships.php">Explorer les bourses</a><a href="<?= BASE_URL ?>/dashboard.php">Mon espace</a><?php endif; ?></nav><div class="nav-user"><?php if (logged_in()): ?><span class="user-greeting">Bonjour, <?= e($_SESSION['first_name'] ?? '') ?></span><form action="<?= BASE_URL ?>/logout.php" method="post"><input type="hidden" name="csrf" value="<?= e(csrf_token()) ?>"><button class="nav-cta" type="submit">Déconnexion ↗</button></form><?php else: ?><a class="nav-cta" href="<?= BASE_URL ?>/auth.php">Se connecter ↗</a><?php endif; ?></div></header><main class="inner-main"><?php if ($flash): ?><div class="flash <?= e($flash['type']) ?>"><?= e($flash['message']) ?></div><?php endif; ?>
<?php }
function page_footer(): void { ?></main><footer><a class="brand footer-brand" href="<?= BASE_URL ?>/index.php"><span class="brand-mark">B</span><span>Bourse<span>Link</span></span></a><p>© <?= date('Y') ?> BourseLink. Tous droits réservés.</p><a href="<?= BASE_URL ?>/index.php">Retour à l'accueil ↑</a></footer><script src="<?= BASE_URL ?>/assets/app.js"></script></body></html><?php }
