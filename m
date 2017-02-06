From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: init at 2016-11-03
Date: Mon, 06 Feb 2017 16:44:29 +0000
Message-ID: <22438.rc99628290@nixpkgs.nixlore.dev>
In-Reply-To: <22438.rc99598049@nixpkgs.nixlore.dev>
References: <22438@nixpkgs.nixlore.dev> <22438.rc99598049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22438#discussion_r99628290
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, libpcap }:
> +
> +stdenv.mkDerivation rec {
> +  name = "masscan-${version}";
> +  version = "2017-02-04";

The last release is 3 years old and in the meantime many bugfixes and patches have been committed.
