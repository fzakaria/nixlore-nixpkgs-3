From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:47:03 +0000
Message-ID: <520196.rc4928084661@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4917305718@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4917305718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4928084661
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215104703.CsERabU4lqYEwgvox_ckn9jmGW9dV2toj3ipPvjjZ5U@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchLFS = true;
> +  };
> +
> +  sourceRoot = "source/python/mcap";
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm

done
