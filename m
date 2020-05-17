From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 17:39:56 +0000
Message-ID: <87887.rc426286267@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426283514@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426283514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426286267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  , cmake
> +  , pkg-config
> +  , cryptopp
> +  , qtbase
> +}:
> +
> +stdenv.mkDerivation rec {
> +

Actually, an empty line is still here.
