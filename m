From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.5.3 -> 0.5.4
Date: Wed, 01 Feb 2017 10:37:41 +0000
Message-ID: <22331.rc98866366@nixpkgs.nixlore.dev>
In-Reply-To: <22331.patch.93392fb66632@nixpkgs.nixlore.dev>
References: <22331@nixpkgs.nixlore.dev> <22331.patch.93392fb66632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22331#discussion_r98866366
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -12,14 +12,14 @@ buildGoPackage rec {
>      owner = "hashicorp";
>      repo = "nomad";
>      inherit rev;
> -    sha256 = "06s4irjz7k5qp895hvwv68xmr6mdq8bv91vhgh6rmx58my8jb68b";
> +    sha256 = "0xj2asapl63rkr04lr7vdvdykmbsqvnglgfbf4wz3i2dn8bfwwam";

The hash doesn't match for me:

    output path ‘/nix/store/l0n80d9p8hfv9m0asprskfwz97i3qpwr-nomad-v0.5.4-src’ has r:sha256 hash ‘0x7bi6wq7kpqv3wfhk5mqikj4hsb0f6lx867xz5l9cq3i39b5gj3’ when ‘0xj2asapl63rkr04lr7vdvdykmbsqvnglgfbf4wz3i2dn8bfwwam’ was expected
