From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 13:22:02 +0000
Message-ID: <603642.rc4962784966@nixpkgs.nixlore.dev>
In-Reply-To: <603642.rc4962258664@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev> <603642.rc4962258664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642#discussion_r4962784966
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taldir/package.nix b/pkgs/by-name/ta/taldir/package.nix
> @@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
>    version = "1.0.5";
>  
>    src = fetchgit {
> -    url = "https://git-www.taler.net/taldir.git";
> +    url = "https://git.taler.net/taldir.git";

Yeah, this and other taler components may need some updating, which can indeed be done later.
