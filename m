From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-media: init at 1.18
Date: Fri, 01 Dec 2017 20:43:05 +0000
Message-ID: <32151.rc154444080@nixpkgs.nixlore.dev>
In-Reply-To: <32151.patch.1947066f7da4@nixpkgs.nixlore.dev>
References: <32151@nixpkgs.nixlore.dev> <32151.patch.1947066f7da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32151#discussion_r154444080
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-media/default.nix b/pkgs/desktops/mate/mate-media/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Media tools for MATE";
> +    homepage = http://mate-desktop.org;
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.romildo maintainers.chpatrick ];

Has @romildo agreed to be co-maintainer?
