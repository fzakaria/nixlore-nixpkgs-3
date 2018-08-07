From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-theme-feedly: Init at 1.4.0
Date: Tue, 07 Aug 2018 21:00:30 +0000
Message-ID: <44634.rc208383730@nixpkgs.nixlore.dev>
In-Reply-To: <44634.patch.bc3afa0dd8bb@nixpkgs.nixlore.dev>
References: <44634@nixpkgs.nixlore.dev> <44634.patch.bc3afa0dd8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44634#discussion_r208383730
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/theme-feedly/default.nix b/pkgs/servers/tt-rss/theme-feedly/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, ... }: stdenv.mkDerivation rec {

I don't think you need `...` here. AFAIK the use of `...` is discouraged as well.
