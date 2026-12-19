From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 21:19:53 +0000
Message-ID: <520196.rc4989991013@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4989671780@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4989671780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989991013
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10884,6 +10884,7 @@ self: super: with self; {
>    mcap = callPackage ../development/python-modules/mcap { };
>  
>    mcap-protobuf-support = callPackage ../development/python-modules/mcap-protobuf-support { };
> +

done
