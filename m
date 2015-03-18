From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim: Fix vim_configurable options
Date: Wed, 18 Mar 2015 22:52:10 +0000
Message-ID: <6888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6888
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mzscheme and tcl were using `--enable-mzscheme` and `--enable-tcl` when
those are not actual flags. They should be set to `*interp` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6888
base-commit: 38db12b96da7b50dc6ace73c1b29882740e1581a
