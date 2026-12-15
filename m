From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:46:54 +0000
Message-ID: <520196.rc4928082732@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4917298751@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4917298751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4928082732
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215104654.kK02nnt6_B7yulyBVpBagrFV5FKtOy6u3F3NfEiuT-U@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "foxglove";
> +    repo = "mcap";
> +    rev = "releases/python/mcap/v${finalAttrs.version}";
> +    hash = "sha256-DzXce7PP/4qL/wY7Mn6JOsb28TAOcoLulSLnO8c+djw=";
> +    fetchLFS = true;
> +  };
> +
> +  sourceRoot = "source/python/mcap";

done
