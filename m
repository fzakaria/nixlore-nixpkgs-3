From: "projedi" <projedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gibo: init at 1.0.4
Date: Mon, 21 Dec 2015 21:50:55 +0000
Message-ID: <11871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11871
X-GitHub-Login: projedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked on Darwin and NixOS, builds, seems to work fine.

There's also a mandatory initialization step (`gibo -u`) which performs a `git clone` into `$HOME/.gitignore-boilerplates`. I'm not sure if I should've done it here myself (if so, at which phase?) and so left it on the user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11871
base-commit: 7f8771ff5c952cd0e17f805681df5293445e999b
