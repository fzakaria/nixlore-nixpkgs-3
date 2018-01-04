From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Thu, 04 Jan 2018 14:29:03 +0000
Message-ID: <30882.rc159664260@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r159664260
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -10,8 +10,7 @@ stdenv.mkDerivation rec {
>      sha256 = "10y5pbkcj5gkijcgnlvrh6q2prpnvsgihb9asz3zfp66mcjwzsy3";
>    };
>  
> -  nativeBuildInputs = [ flex bison pkgconfig swig which ];

No, it builds a Python extension module.
