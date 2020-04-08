From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 4.9.1 -> 4.9.2
Date: Wed, 08 Apr 2020 15:33:03 +0000
Message-ID: <84606.r390089445@nixpkgs.nixlore.dev>
In-Reply-To: <84606@nixpkgs.nixlore.dev>
References: <84606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84606#pullrequestreview-390089445
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] built on NixOS unstable
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84606/build.nix
[14 built, 67 copied (89.7 MiB), 19.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84606
2 package marked as broken and skipped:
reposurgeon rssh

2 package blacklisted:
tests.nixos-functions.nixos-test tests.nixos-functions.nixosTest-test

12 package built:
cabal2nix crip cvs cvs2svn cvs_fast_export cvsps cvsq dep2nix nano nix-prefetch-cvs nix-prefetch-scripts nix-update-source
```
- [x] tested nano, the editor works. I did not test the other binaries/scripts and wonder why nano triggered a rebuild there.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
