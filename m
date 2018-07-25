From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 14:55:12 +0000
Message-ID: <44092.rc205142602@nixpkgs.nixlore.dev>
In-Reply-To: <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205142602
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -29,6 +29,13 @@ rec {
>      platform = platforms.aarch64-multiplatform;
>    };
>  
> +  powerpc64le-multiplatform = rec {
> +    config = "powerpc64le-unknown-linux-gnu";
> +    arch = "ppc64le";

What is this? I removed arch from these a few months ago. You mean the GCC or Linux Arch?
