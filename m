From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:43:26 +0000
Message-ID: <520196.rc4928038071@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4917188550@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4917188550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4928038071
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215104326.roZ-QHmUMP6IktXan1H6vxkpgOE1My__HX7uOrqK8bE@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  setuptools,
> +  setuptools-scm,
> +  zstandard,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "mcap";
> +  version = "1.6.0";

done. You do realize that this cannot be a valid reason for a block, right?
