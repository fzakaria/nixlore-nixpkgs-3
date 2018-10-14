From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adoptopenjdk-bin: init at 11
Date: Sun, 14 Oct 2018 05:49:03 +0000
Message-ID: <48322.rc224980344@nixpkgs.nixlore.dev>
In-Reply-To: <48322.rc224980226@nixpkgs.nixlore.dev>
References: <48322@nixpkgs.nixlore.dev> <48322.rc224980226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48322#discussion_r224980344
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -309,6 +309,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      fullName = "GNU General Public License v2.0 only";
>    };
>  
> +  gpl2Classpath = {
> +    spdxId = "GPL-2.0 WITH Classpath-exception-2.0";

Fixed.
