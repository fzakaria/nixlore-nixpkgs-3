From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hiredis-py: init at 1.0.0
Date: Wed, 19 Jun 2019 16:55:20 +0000
Message-ID: <63509.rc295403762@nixpkgs.nixlore.dev>
In-Reply-To: <63509.rc295273761@nixpkgs.nixlore.dev>
References: <63509@nixpkgs.nixlore.dev> <63509.rc295273761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63509#discussion_r295403762
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiredis-py/default.nix b/pkgs/development/python-modules/hiredis-py/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv
> +, fetchurl
> +, buildPythonPackage
> +}:
> +buildPythonPackage rec {

I had removed `rec` and split adding myself to maintainers into another commit.
