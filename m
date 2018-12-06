From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: init at 0.2.17
Date: Thu, 06 Dec 2018 13:24:04 +0000
Message-ID: <51569.rc239450054@nixpkgs.nixlore.dev>
In-Reply-To: <51569.rc239416386@nixpkgs.nixlore.dev>
References: <51569@nixpkgs.nixlore.dev> <51569.rc239416386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51569#discussion_r239450054
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/polkadot/default.nix b/pkgs/applications/altcoins/polkadot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "polkadot-${version}";
> +  version = "0.2.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "paritytech";
> +    repo = "substrate";

Detailed explanation here: https://github.com/paritytech/polkadot#1-note
