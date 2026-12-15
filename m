From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:43:04 +0000
Message-ID: <520196.rc4928033603@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4917172358@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4917172358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4928033603
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215104304.yN0OUwPH9xYXhSgYDcWOVDJc4YVHLZAI76r1tXlxe5k@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  httpx,
> +  pillow,
> +  psutil,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {

the dependencies have been added to `rosbag-resurrector`
