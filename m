From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 12:01:15 +0000
Message-ID: <603642.rc4961795281@nixpkgs.nixlore.dev>
In-Reply-To: <603642.patch.3179f3fd7987@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev> <603642.patch.3179f3fd7987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642#discussion_r4961795281
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
> @@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
>    doCheck = false;
>  
>    meta = {
> -    homepage = "https://git-www.taler.net/libeufin.git";
> +    homepage = "https://git.taler.net/gnunet/libeufin";

Also 404
