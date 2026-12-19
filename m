From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 19:55:45 +0000
Message-ID: <520196.rc4989671780@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.155e2b057c0a@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.155e2b057c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989671780
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219195545.jtvCB4yaLZxGsZ8S4-U2W4s7Dc5BHL9xBYbSTj3pqhc@z>

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10884,6 +10884,7 @@ self: super: with self; {
>    mcap = callPackage ../development/python-modules/mcap { };
>  
>    mcap-protobuf-support = callPackage ../development/python-modules/mcap-protobuf-support { };
> +

This newline should be part of the previous commit.
