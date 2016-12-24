From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] os-prober: init at 1.65
Date: Sat, 24 Dec 2016 12:18:20 +0000
Message-ID: <21385.rc93816603@nixpkgs.nixlore.dev>
In-Reply-To: <21385.patch.7c5aa58d678c@nixpkgs.nixlore.dev>
References: <21385@nixpkgs.nixlore.dev> <21385.patch.7c5aa58d678c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21385#discussion_r93816603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/os-prober/default.nix b/pkgs/tools/misc/os-prober/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    version = "1.65";
>    name = "os-prober-${version}";
>    src = fetchurl {
> -    url = "mirror://debian/debian/pool/main/o/os-prober_${version}.tar.xz";
> +    url = "mirror://debian/pool/main/o/os-prober/os-prober_${version}.tar.xz";
>      md5 = "a7e833555f54387a4798ffea8c2bf0d4";

please use sha256 instead of md5 as checksum.
