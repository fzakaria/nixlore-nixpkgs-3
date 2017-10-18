From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.0.3 -> 4.0.4
Date: Wed, 18 Oct 2017 18:50:24 +0000
Message-ID: <30545.rc145507909@nixpkgs.nixlore.dev>
In-Reply-To: <30545.patch.c9da6d37e933@nixpkgs.nixlore.dev>
References: <30545@nixpkgs.nixlore.dev> <30545.patch.c9da6d37e933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30545#discussion_r145507909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
> @@ -37,6 +37,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      # cannot find postgresql libs on macos x
>      license = licenses.gpl2;
> -    maintainers = [ maintainers.mic92 maintainers.nhooyr ];
> +    maintainers = [ maintainers.mic92 ];

removed
