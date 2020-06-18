From: "tobkratz" <tobkratz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mailspring
Date: Thu, 18 Jun 2020 18:06:12 +0000
Message-ID: <69027.rc442409552@nixpkgs.nixlore.dev>
In-Reply-To: <69027.patch.eaedbd083e6a@nixpkgs.nixlore.dev>
References: <69027@nixpkgs.nixlore.dev> <69027.patch.eaedbd083e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69027#discussion_r442409552
X-GitHub-Login: tobkratz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -0,0 +1,92 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +
> +let mailspring-deb = pkgs.stdenv.mkDerivation rec {
> +  name = "mailspring-deb";
> +  version = "1.6.3";

newest Version is 1.7.8 with hash 1kh5q5jhbjyfn9rxinwsnfm6v6dmjh8xrra8p2jii83d7f0vyzr0. May wanna update this
