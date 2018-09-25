From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.10.1 -> 1.15.0
Date: Tue, 25 Sep 2018 16:38:26 +0000
Message-ID: <47348.rc220267488@nixpkgs.nixlore.dev>
In-Reply-To: <47348.patch.f34649e7f53e@nixpkgs.nixlore.dev>
References: <47348@nixpkgs.nixlore.dev> <47348.patch.f34649e7f53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47348#discussion_r220267488
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -1,14 +1,14 @@
> [...]
> -  version = "1.10.1";
> +  version = "1.15.0";
>    name = "grpc-${version}";
>    src = fetchurl {
>      url = "https://github.com/grpc/grpc/archive/v${version}.tar.gz";
> -    sha256 = "0l721r24d6wz889vz4g6i67ijz0zc0ah967i3immi90zdmjwlyjg";
> +    sha256 = "0jv3p7i047ay6jak4i9fr9fs39w760hfl4ls0mzgih2i7i7w6g01";
>    };

Could you switch to `fetchFromGitHub`? GitHub archives do not have a stable hash.
