From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 19:59:06 +0000
Message-ID: <520196.rc4989685533@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.b8bf0fe8c2ba@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.b8bf0fe8c2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989685533
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219195906.VS1YmsEclfthEnRcU1-ekKSa5d5xxl2VDTodQqeQHB4@z>

> diff --git a/pkgs/by-name/ro/rosbag-resurrector/package.nix b/pkgs/by-name/ro/rosbag-resurrector/package.nix
> @@ -1 +1 @@
> -{ python3Packages }: with python3Packages; toPythonApplication rosbag-resurrector
> +{ python3Packages }: python3Packages.toPythonApplication python3Packages.rosbag-resurrector

This file should be _added_ in the last commit, not modified!
