From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_modules/misc/version.nix:_populate_nixosRevisio?= =?utf-8?q?n_based_on_<nixpkgs/.g=E2=80=A6?=
Date: Mon, 23 May 2016 12:36:06 +0000
Message-ID: <15624.c220967874@nixpkgs.nixlore.dev>
In-Reply-To: <15624@nixpkgs.nixlore.dev>
References: <15624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15624#issuecomment-220967874
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for pointing `builtins.match` @edolstra, I grepped for `regex` and couldn't find it :-)

I used it in latest commit and also handled the `packed-refs` case that packs away ref files when invoking `git gc`.
