From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170425 -> unstable-2018-03-25
Date: Sat, 17 Nov 2018 20:13:54 +0000
Message-ID: <50517.rc234419900@nixpkgs.nixlore.dev>
In-Reply-To: <50517.rc234418795@nixpkgs.nixlore.dev>
References: <50517@nixpkgs.nixlore.dev> <50517.rc234418795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50517#discussion_r234419900
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -10,24 +10,28 @@
> [...]
>      intltool
>      automake111x
>      autoconf
>      libtool
> +  ];
>  
> +  buildInputs = with gnome2; [
>      gnome-common

Yes ok, it still builds and runs when doing what you suggests.
