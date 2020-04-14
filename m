From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils needs patching for `bdist_rpm` to work
Date: Tue, 14 Apr 2020 11:54:15 +0000
Message-ID: <85204.c613398240@nixpkgs.nixlore.dev>
In-Reply-To: <85204@nixpkgs.nixlore.dev>
References: <85204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85204#issuecomment-613398240
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Do you maybe have a hint on why my try on fixing this via: https://github.com/knedlsepp/nixpkgs/commit/c4211db43fb6352f7184693ca47fb42c7eb05357
fails during evaluation with:
```
$ nix-build -A python37
error: anonymous function at /home/josef.kemetmueller/Code/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta', at /home/josef.kemetmueller/Code/nixpkgs/pkgs/build-support/fetchpatch/default.nix:18:1
(use '--show-trace' to show detailed location information)
```
