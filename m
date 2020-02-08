From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 11:03:32 +0000
Message-ID: <79468.rc376703508@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376647716@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376647716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376703508
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec-bsc/default.nix b/pkgs/development/compilers/bluespec-bsc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/B-Lang-org/bsc/pull/15/commits/9f6a5449c1db10d6124133c3ae2f442ebcc4f6b1.patch";
> +      sha256 = "0nlvpmw8blfwihlvaygx1ai0mihgiwajmp8zkkivi2gvk83cccs0";
> +    })
> +  ];
> +
> +  preBuild = ''
> +    chmod +x src/comp/wrapper.sh

Thanks! Updated.
