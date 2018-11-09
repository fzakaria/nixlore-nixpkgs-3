From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Fri, 09 Nov 2018 08:55:37 +0000
Message-ID: <50003.rc232179212@nixpkgs.nixlore.dev>
In-Reply-To: <50003.patch.fba452f55696@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.patch.fba452f55696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r232179212
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -1,9 +1,142 @@
> [...]
> +, "fetch-bower"
> +, "forever"
> +, "git-run"
> +, "git-ssb"
> +, "git-standup"
> +, "graphql-cli"
>  , "grunt-cli"
> +, { "guifi-earth": "https://github.com/jmendeth/guifi-earth/tarball/f3ee96835fd4fb0e3e12fadbd2cb782770d64854 " }

Seems old, not sure if it still works: https://github.com/jmendeth/guifi-earth
