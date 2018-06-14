From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.cmd2: 0.8.0 -> 0.9.1
Date: Thu, 14 Jun 2018 12:51:54 +0000
Message-ID: <41934.c397283683@nixpkgs.nixlore.dev>
In-Reply-To: <41934@nixpkgs.nixlore.dev>
References: <41934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41934#issuecomment-397283683
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

name of the package is cmd2; the versions are respectively 0.8 and 0.9 so I
believe cmd2_8 is better ?

2018-06-14 21:40 GMT+09:00 Frederik Rietdijk <notifications@github.com>:

> *@FRidh* commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/python-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/41934#discussion_r195405895>:
>
> > @@ -9142,7 +9142,9 @@ in {
>     cachetools_1 = callPackage ../development/python-modules/cachetools/1.nix {};
>     cachetools = callPackage ../development/python-modules/cachetools {};
>
> -  cmd2 = callPackage ../development/python-modules/cmd2 {};
> +  cmd2_8 = callPackage ../development/python-modules/cmd2/old.nix {};
>
> cmd_2_8
> cmd_2_9
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/41934#pullrequestreview-128768278>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOumV-lO5kcDvJsbvZm5ebXpE0o6Eks5t8lmogaJpZM4UmiDD>
> .
>
