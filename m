From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 06:02:50 +0000
Message-ID: <55587.rc255813283@nixpkgs.nixlore.dev>
In-Reply-To: <55587.rc255730351@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.rc255730351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r255813283
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "yubikey-manager-qt";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://developers.yubico.com/yubikey-manager-qt/Releases/yubikey-manager-qt-${version}.tar.gz";

Yes.
