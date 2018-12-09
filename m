From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Sun, 09 Dec 2018 09:54:37 +0000
Message-ID: <51733.rc240030357@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r240030357
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,52 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  name = "libnvidia-container-${version}";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "libnvidia-container";
> +    rev = "deccb2801502675bd283c6936861814dbca99ecd";

and here: https://github.com/NVIDIA/libnvidia-container/releases
