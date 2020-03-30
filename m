From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xow: init at 0.4
Date: Mon, 30 Mar 2020 04:19:09 +0000
Message-ID: <83732.rc399919073@nixpkgs.nixlore.dev>
In-Reply-To: <83732.patch.081ed8f01261@nixpkgs.nixlore.dev>
References: <83732@nixpkgs.nixlore.dev> <83732.patch.081ed8f01261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83732#discussion_r399919073
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, libusb }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xow";
> +  version = "0.3";

https://github.com/medusalix/xow/releases/tag/v0.4 has been released in the meanwhile.
