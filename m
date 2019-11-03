From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Sun, 03 Nov 2019 15:05:43 +0000
Message-ID: <72714.rc341856089@nixpkgs.nixlore.dev>
In-Reply-To: <72714.patch.58f3385a571c@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev> <72714.patch.58f3385a571c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#discussion_r341856089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zmalllinugz/default.nix b/pkgs/os-specific/linux/zmalllinugz/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +in
> +stdenv.mkDerivation rec {
> +  name = "zmalllinugz";
> +
> +  srcs = [ src config ];
> +
> +  dontConfigure=true;

missing spaces
