From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Parity: ethereum client
Date: Wed, 21 Feb 2018 21:48:19 +0000
Message-ID: <35263.rc169788480@nixpkgs.nixlore.dev>
In-Reply-To: <35263.rc169706159@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev> <35263.rc169706159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263#discussion_r169788480
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/parity/beta.nix b/pkgs/applications/altcoins/parity/beta.nix
> @@ -0,0 +1,7 @@
> +let
> +  version     = "1.9.3";
> +  sha256      = "19qyp6kafnnfhdnbq745v8zybnqizjzzc3k4701ly9hf0dvx53ka";
> +  cargoSha256 = "1vdvqs6ligp5fkw5s7v44vwqwz5dqa0ipilx0piz6swz0drilima";
> +  patches     = [ ./patches/vendored-sources-1.9.patch ];

It will be cool to drop this patches, but as I see PR is WIP, is it will merged in near time?
