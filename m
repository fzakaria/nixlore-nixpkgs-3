From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Fri, 18 Dec 2026 15:28:01 +0000
Message-ID: <520196.rc4979446398@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4975846761@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4975846761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4979446398
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218152801.K63CaKUTYfUD3YfKUljZKrkTi8ThUuV96_7poSqXDVY@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "resurrector --version";
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/vikramnagashoka/rosbag-resurrector/releases/tag/${finalAttrs.src.tag}";
> +    description = "Pandas-like analysis for robotics bag files with health checks, sync, ML export, semantic search, and WebSocket bridge.";

done
