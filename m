From: "mattcode55" <mattcode55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: 0.10.3.1 -> 0.11.0.0
Date: Sat, 16 Sep 2017 11:25:58 +0000
Message-ID: <29464.rc139284474@nixpkgs.nixlore.dev>
In-Reply-To: <29464.patch.4a24a2ba93a3@nixpkgs.nixlore.dev>
References: <29464@nixpkgs.nixlore.dev> <29464.patch.4a24a2ba93a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29464#discussion_r139284474
X-GitHub-Login: mattcode55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monero/default.nix b/pkgs/applications/misc/monero/default.nix
> @@ -30,7 +30,6 @@ stdenv.mkDerivation {
>          bin/monerod \
>          bin/monero-blockchain-export \
>          bin/monero-blockchain-import \
> -        bin/monero-utils-deserialize \

Just to justify removing this line, `monero-utils-deserialize` isn't built by default after monero-project/monero@71e2876033e0a5a814f464cad4b1f2459f3ec395.
