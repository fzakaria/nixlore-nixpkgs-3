From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 20161209 -> 20161218
Date: Mon, 19 Dec 2016 16:01:56 +0000
Message-ID: <21282.rc93060553@nixpkgs.nixlore.dev>
In-Reply-To: <21282@nixpkgs.nixlore.dev>
References: <21282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21282#discussion_r93060553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -6,11 +6,11 @@ assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "4.1";
> [...]
>  
> -  version = "0.0.20161209";
> +  version = "0.0.20161218";
>  
>    src = fetchurl {
>      url    = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
> -    sha256 = "11n8dq8a8w0qj8xg5np9w02kmk14hn5hphv2h4bjw9hs8yxvkaya";
> +    sha256 = "0d5grn3jvc1byammwlq0hbpdbcs7d28fjarw8kam6fpcnalw2y4y";

you are looking for this one: https://github.com/NixOS/nixpkgs/pull/21277/commits/9522e59a3b5f4dd036433ea54f9eaa1e6adcb14c#diff-cdcb747370d48836cde962abc9adbba1R5
