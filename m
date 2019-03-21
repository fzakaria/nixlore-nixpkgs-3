From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifiStable: 5.10.19 -> 5.10.20
Date: Thu, 21 Mar 2019 22:21:49 +0000
Message-ID: <57989.rc267979133@nixpkgs.nixlore.dev>
In-Reply-To: <57989.rc267571642@nixpkgs.nixlore.dev>
References: <57989@nixpkgs.nixlore.dev> <57989.rc267571642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57989#discussion_r267979133
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
> @@ -35,7 +35,7 @@ let
>        description = "Controller for Ubiquiti UniFi access points";
>        license = licenses.unfree;
>        platforms = platforms.unix;
> -      maintainers = with maintainers; [ erictapen ];
> +      maintainers = with maintainers; [ bachp 0x4A6F ];

Fixed
