From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Wed, 18 Oct 2017 12:13:13 +0000
Message-ID: <30473.rc145394807@nixpkgs.nixlore.dev>
In-Reply-To: <30473.r70186903@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.r70186903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145394807
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -39,6 +39,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      url = http://developer.amd.com/amd-license-agreement/;
>    };
>  
> +  apache2 = spdx {

This is the `asl20`
