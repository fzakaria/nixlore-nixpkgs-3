From: "yippii" <yippii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-calendar-app: init at 1.144.0
Date: Sat, 21 Nov 2026 08:33:45 +0000
Message-ID: <587863.rc4651602924@nixpkgs.nixlore.dev>
In-Reply-To: <587863.rc4640935654@nixpkgs.nixlore.dev>
References: <587863@nixpkgs.nixlore.dev> <587863.rc4640935654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587863#discussion_r4651602924
X-GitHub-Login: yippii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121083345.JV-ewXwBnXsyBwrfx5jzJDPuY03_OaGcmw01z2K3juI@z>

> diff --git a/pkgs/by-name/no/notion-calendar-app/package.nix b/pkgs/by-name/no/notion-calendar-app/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/Applications
> +    mv Notion\ Calendar.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Time, scheduling, and tasks — all in one beautiful calendar.";

I don't actually know, because I took this from their homepage, and this is their description of the application, so I would like to keep it as is. Also, it is a calendar app made by Notion, but I don't think its main selling point is the integration with Notion
