From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: use fetchFromCodeberg
Date: Wed, 16 Dec 2026 12:24:06 +0000
Message-ID: <603169.rc4945748989@nixpkgs.nixlore.dev>
In-Reply-To: <603169.rc4945711628@nixpkgs.nixlore.dev>
References: <603169@nixpkgs.nixlore.dev> <603169.rc4945711628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603169#discussion_r4945748989
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -15,9 +15,9 @@ buildGoModule (finalAttrs: {
>    version = "0.10.2";
>    __structuredAttrs = true;
>  
> -  # fetchFromCodeberg tries to download tar.gz from codeberg and times out frequently

(it'll also probably not be zero rebuilds because of the differences between archives and fetchgit)
