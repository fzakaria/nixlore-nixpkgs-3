From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unknown_hash_algorithm_=E2=80=98sha512=E2=80=99_when_--upgr?= =?utf-8?q?ade_to_16.03?=
Date: Tue, 10 May 2016 10:06:32 +0000
Message-ID: <15349.c218114249@nixpkgs.nixlore.dev>
In-Reply-To: <15349@nixpkgs.nixlore.dev>
References: <15349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15349#issuecomment-218114249
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> following this guide.

I installed (nix-install-package) new nix from
http://hydra.nixos.org/build/34883313
but seems to me, my system is broken now...
Still the same thing — unknown hash algorithm ‘sha512’
And in addition,
error: creating statement: table ValidPaths has no column named ultimate
when trying to --upgrade or even nix-collect-garbage

I always can fully reinstall the system, it's not very difficult because of Nix system, but i prefer to find another way...
