From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pull request #78601 from foxit64/master
Date: Tue, 28 Jan 2020 13:11:53 +0000
Message-ID: <78601.rc371792386@nixpkgs.nixlore.dev>
In-Reply-To: <78601.patch.0218f30af58b@nixpkgs.nixlore.dev>
References: <78601@nixpkgs.nixlore.dev> <78601.patch.0218f30af58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78601#discussion_r371792386
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
> @@ -27,6 +27,6 @@ buildGoPackage rec {
>      description = "The plugin-driven server agent for collecting & reporting metrics.";
>      license = licenses.mit;
>      homepage = https://www.influxdata.com/time-series-platform/telegraf/;
> -    maintainers = with maintainers; [ mic92 roblabla ];
> +    maintainers = with maintainers; [ mic92 roblabla foxit64 ];

also add yourself to maintainers/maintainer-list.nix
