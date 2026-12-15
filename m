From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:46:33 +0000
Message-ID: <520196.rc4928078469@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4917283971@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4917283971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4928078469
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215104633.Sra95FUnILRwyEO4K5kSK6z7MfBXOmbjhHeuT0l2oQI@z>

> diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "foxglove";
> +    repo = "mcap";
> +    tag = "releases/python/mcap-ros2-support/v${finalAttrs.version}";
> +    hash = "sha256-DzXce7PP/4qL/wY7Mn6JOsb28TAOcoLulSLnO8c+djw=";

The tags have been entered correctly. I cannot influence the hash algorithm.
