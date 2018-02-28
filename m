From: "adamruzicka" <adamruzicka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-git: 0.8.10 -> 0.8.11
Date: Wed, 28 Feb 2018 22:32:04 +0000
Message-ID: <36144.rc171407442@nixpkgs.nixlore.dev>
In-Reply-To: <36144.patch.98c8e99da86f@nixpkgs.nixlore.dev>
References: <36144@nixpkgs.nixlore.dev> <36144.patch.98c8e99da86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36144#discussion_r171407442
X-GitHub-Login: adamruzicka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7217,6 +7217,7 @@ in {
>        description = "Push and pull from a Git server using Mercurial";
>        homepage = http://hg-git.github.com/;
>        maintainers = with maintainers; [ koral ];
> +      license = stdenv.lib.licenses.gpl2;

[Source: COPYING in source repo](https://bitbucket.org/durin42/hg-git/src/70c9dfdb0bc1091b436f2ac6b5458cc10af7a52e/COPYING)
