From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sun, 17 Jun 2018 22:27:08 +0000
Message-ID: <42122.rc195943607@nixpkgs.nixlore.dev>
In-Reply-To: <42122.rc195938362@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.rc195938362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r195943607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff b/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff
> @@ -0,0 +1,26 @@
> +diff --git a/src/reader.c b/src/reader.c

Could you `fetchurl` it from there instead: `https://aur.archlinux.org/cgit/aur.git/tree/register.patch?h=guile-reader-git&id=52beb87d4f6ff4c59e6b301ac1fbd574e0d9eaf2`
