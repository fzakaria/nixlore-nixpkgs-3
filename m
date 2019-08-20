From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: init at unstable-2019-07-31
Date: Tue, 20 Aug 2019 09:57:12 +0000
Message-ID: <67053.rc315605191@nixpkgs.nixlore.dev>
In-Reply-To: <67053.rc315603635@nixpkgs.nixlore.dev>
References: <67053@nixpkgs.nixlore.dev> <67053.rc315603635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67053#discussion_r315605191
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uhubctl/default.nix b/pkgs/tools/misc/uhubctl/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, fetchFromGitHub
> +, libusb
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "uhubctl";
> +  version = "2.0.0-dev-1961aa0";

Fixed in fce13d627a249c0c4f27ff3f08a73beb9a02fabb
