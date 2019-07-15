From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Mon, 15 Jul 2019 14:14:37 +0000
Message-ID: <64738.rc303457608@nixpkgs.nixlore.dev>
In-Reply-To: <64738.patch.fc4ca1aead49@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.patch.fc4ca1aead49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r303457608
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Autonomous (self-hosted) BitTorrent DHT search engine suite.";
> +    homepage    = https://github.com/boramalper/magnetico;
> +    license     = licenses.agpl3;
> +    maintainers = with maintainers; [ rnhmjoj ];
> +    platforms   = platforms.all;

```suggestion
```

Already set by `buildGoModule`.
