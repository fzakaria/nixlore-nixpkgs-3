From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:24:23 +0000
Message-ID: <520196.rc4917188550@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.40f6e7e4dbf9@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.40f6e7e4dbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917188550
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214172423.oqtKPsWHW8ANtkkPr3vHY5It4xl93Mu6co9ZN4e8iec@z>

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

1.7.0 is available
