From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: init at 2.16.1
Date: Wed, 28 Sep 2016 20:19:36 +0000
Message-ID: <19036.rc81007825@nixpkgs.nixlore.dev>
In-Reply-To: <19036.rc80935080@nixpkgs.nixlore.dev>
References: <19036@nixpkgs.nixlore.dev> <19036.rc80935080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19036#discussion_r81007825
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "12fqgk54fnnibqiq82p4g2k6qnw3iy6dd64csmlf73yi67za5iwf";
> +    deepClone = true;
> +  };
> +
> +  buildInputs = [ fuse pkgconfig which attr pandoc git ];
> +
> +  makeFlags = [ "PREFIX=$(out)" "XATTR_AVAILABLE=1" ];
> +

fixed
