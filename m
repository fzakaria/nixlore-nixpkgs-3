From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 14:04:04 +0000
Message-ID: <87887.rc426265381@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426255848@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426255848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426265381
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "19nyr3gmfxak0zdzibs1pjcdaxyy8x7jvrhgi3bsg9jbgf1m6xsr";
> +  };
> +
> +  patches = [ ./core-cmake-cxx.patch ./cmakelists.patch ];
> +
> +  nativeBuildInputs = [ cmake  ];
> +
> +  depsBuildBuild = [ pkg-config ];

Fixed here https://github.com/NixOS/nixpkgs/pull/87887/commits/664712ac31668923f8c6de57aaaac4f4379ed927.
