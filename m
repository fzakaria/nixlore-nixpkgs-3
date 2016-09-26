From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki: signup and password reset broken - PHP mail() error
Date: Mon, 26 Sep 2016 09:47:51 +0000
Message-ID: <18974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18974
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Signup and Password Reset are broken on Nix Wiki.
### Steps to reproduce
1. Try to sign up
2. Get Error:

> Nix Wiki could not send your confirmation mail. Please check your email address for invalid characters.
> Mailer returned: Unknown error in PHP's mail() function.

Account is created and you are logged in but after the validation period expires you are no longer able to log in. Password reset doesn't work because of the same error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18974
