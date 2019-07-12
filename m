From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rpc: init at 3.4.0
Date: Fri, 12 Jul 2019 11:08:25 +0000
Message-ID: <63496.rc302936366@nixpkgs.nixlore.dev>
In-Reply-To: <63496.rc302935269@nixpkgs.nixlore.dev>
References: <63496@nixpkgs.nixlore.dev> <63496.rc302935269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63496#discussion_r302936366
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-rpc/default.nix b/pkgs/development/libraries/discord-rpc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Official library to interface with the Discord client";
> +    homepage = "https://github.com/discordapp/discord-rpc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tadeokondrak ];
> +    platforms = platforms.all;

Pushed an attempt, but I don't have a Darwin machine so if it fails I'll remove it from platforms.
