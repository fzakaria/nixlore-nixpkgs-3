From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: 3.10.103 -> 3.10.104
Date: Wed, 26 Oct 2016 20:57:16 +0000
Message-ID: <19890.rc85218658@nixpkgs.nixlore.dev>
In-Reply-To: <19890.patch.e4773819f419@nixpkgs.nixlore.dev>
References: <19890@nixpkgs.nixlore.dev> <19890.patch.e4773819f419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19890#discussion_r85218658
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-3.10.nix b/pkgs/os-specific/linux/kernel/linux-3.10.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "3.10.103";
> +  version = "3.10.104";
>    extraMeta.branch = "3.10";
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/kernel/v3.x/linux-${version}.tar.xz";
> -    sha256 = "008dz40zig0fhkm3hjmcn0kn5b1sfvpxb7dc4fbsddb6gifrh44v";
> +    sha256 = "008dz41zig0fhkm3hjmcn0kn5b1sfvpxb7dc4fbsddb6gifrh44v";

output path ‘/nix/store/s2v753v29fq9klfmcdjznz62ib0g0p6n-linux-3.10.104.tar.xz’ has sha256 hash ‘04kc64zdpg8h8655m825lbny3fwvqhmh3mg9h564i2irnll35lp3’ when ‘008dz41zig0fhkm3hjmcn0kn5b1sfvpxb7dc4fbsddb6gifrh44v’ was expected
