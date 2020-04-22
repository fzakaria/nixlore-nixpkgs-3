From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Wed, 22 Apr 2020 13:01:37 +0000
Message-ID: <85698.rc412961388@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r412961388
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23650,6 +23650,10 @@ in
>      };
>    };
>  
> +  nml = callPackage ../games/openttd/nml.nix {};

I am thinking whether the packages should not be named `openttd-nml`and `openttd-grfcodec` instead of `nml` and `grfcodec`, but no strong opinion here.
