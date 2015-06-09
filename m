From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?encountered_with_`_called_with_unexpected_argument_=E2=80=98ext?= =?utf-8?q?ension=E2=80=99_`_when_I_use_this_cutting_edge_version?=
Date: Tue, 09 Jun 2015 14:42:46 +0000
Message-ID: <8245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8245
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `qs@BF:~/Programs/nixpkgs$ nix-env -qa -f .` under my forked directory. But nix exited with unexpected `error: anonymous function at "/home/qs/Programs/nixpkgs/pkgs/development/haskell-modules/default.nix":1:1 called with unexpected argument ‘extension’, at "/home/qs/Programs/nixpkgs/lib/customisation.nix":58:12`.

I tried both `nix-env -qa -f .` and `nix-env -qa` with both nix-1.8 and nix-1.9-pre respectively and all of them gave the same error prompt.

My channel list is: https://nixos.org/channels/nixpkgs-unstable.

It is very suspicious that this issue has some thing to do with haskell-modules, since I usually use cabal2nix to get newer version of haskell packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8245
