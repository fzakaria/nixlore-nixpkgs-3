From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`builder_for_=E2=80=98(...)neovim-ruby-env.drv=E2=80=99_fai?= =?utf-8?q?led_with_exit_code_1`?=
Date: Sat, 03 Mar 2018 06:51:01 +0000
Message-ID: <36196.c370124850@nixpkgs.nixlore.dev>
In-Reply-To: <36196@nixpkgs.nixlore.dev>
References: <36196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36196#issuecomment-370124850
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in
commit 56ed0545915fc61bba37f1b1fa28c18dc36151e1 (gh/nixos-unstable, nixos-unstable)
Author: Gabriel Ebner <gebner@gebner.org>
Date:   Thu Feb 22 21:18:04 2018 +0100

    neovim: fix bundlerEnv
