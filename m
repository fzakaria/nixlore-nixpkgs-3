From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-mastodon: init at 1.4.2
Date: Wed, 07 Aug 2019 16:19:52 +0000
Message-ID: <64584.rc311644081@nixpkgs.nixlore.dev>
In-Reply-To: <64584.patch.d30080584b33@nixpkgs.nixlore.dev>
References: <64584@nixpkgs.nixlore.dev> <64584.patch.d30080584b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64584#discussion_r311644081
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    export BITLBEE_PLUGINDIR=$out/lib/bitlbee
> +    export BITLBEE_DATADIR=$out/share/bitlbee
> +    ./autogen.sh
> +  '';
> +
> +  meta = {
> +    description = "Bitlbee plugin for Mastodon";
> +    homepage = https://alexschroeder.ch/cgit/bitlbee-mastodon/about;

Please quote.
