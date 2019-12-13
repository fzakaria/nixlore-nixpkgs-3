From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Fri, 13 Dec 2019 06:53:27 +0000
Message-ID: <75564.rc357506531@nixpkgs.nixlore.dev>
In-Reply-To: <75564.rc357434023@nixpkgs.nixlore.dev>
References: <75564@nixpkgs.nixlore.dev> <75564.rc357434023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75564#discussion_r357506531
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docker-slim/default.nix b/pkgs/tools/misc/docker-slim/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule, fetchFromGitHub, stdenv, docker }:
> +
> +buildGoModule rec {

Sure, thanks. Can you please tell me how to recognize that myself so I can be better in the future?
