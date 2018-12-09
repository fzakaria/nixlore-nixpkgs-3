From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Sun, 09 Dec 2018 09:54:05 +0000
Message-ID: <51733.rc240030334@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r240030334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  name = "nvidia-docker-${version}";
> +  version = "2.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "nvidia-docker";
> +    rev = "5836467b537cd7c0bfd69a47327c0e62fa11ae29";

here too: https://github.com/NVIDIA/nvidia-docker/releases
