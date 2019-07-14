From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sun, 14 Jul 2019 15:37:05 +0000
Message-ID: <56893.rc303249702@nixpkgs.nixlore.dev>
In-Reply-To: <56893.rc303222499@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev> <56893.rc303222499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#discussion_r303249702
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ili2c/default.nix b/pkgs/tools/misc/ili2c/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "ili2c-${version}";
> +  version = "4.7.11";
> +
> +  buildInputs = [ ant jdk makeWrapper ];
> +
> +  src = fetchFromGitHub {
> +    owner = "claeis";
> +    repo = "ili2c";

Good idea. Changed with https://github.com/NixOS/nixpkgs/compare/b6388f7be50dbb30e56b18acb727fcabd0379fb5..2aaa8876ff68e454ff60fc9a2b6d2174df6bb17a#diff-efa52252ac746605798baf0ce1e25f13R11
