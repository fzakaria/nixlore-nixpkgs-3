From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Tue, 21 Apr 2020 19:24:14 +0000
Message-ID: <85698.rc412429557@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r412429557
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23649,6 +23649,8 @@ in
>        static = true;
>      };
>    };
> +  nml = callPackage ../games/openttd/nml.nix {};

blank line before and after the package
