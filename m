From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav: init at 2.0.0-rc2; betaflight: 3.2.3 -> 3.4.0-rc4
Date: Sat, 26 May 2018 14:16:25 +0000
Message-ID: <40978.rc191049918@nixpkgs.nixlore.dev>
In-Reply-To: <40978.patch.fd004d9f08d1@nixpkgs.nixlore.dev>
References: <40978@nixpkgs.nixlore.dev> <40978.patch.fd004d9f08d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40978#discussion_r191049918
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/stm32/inav/default.nix b/pkgs/development/misc/stm32/inav/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +in stdenv.mkDerivation rec {
> +
> +  name = "inav-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "iNavFlight";
> +    repo = "inav";
> +    rev = "03a5c1922a7c06e18d33de9d0cc09c709b37fcc6";

It would be nice to use the version tag here too.
