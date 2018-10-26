From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 0.9.3 -> 1.3.0 with vendored UI
Date: Fri, 26 Oct 2018 16:43:46 +0000
Message-ID: <49165.rc228594079@nixpkgs.nixlore.dev>
In-Reply-To: <49165.rc228593824@nixpkgs.nixlore.dev>
References: <49165@nixpkgs.nixlore.dev> <49165.rc228593824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49165#discussion_r228594079
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,22 +1,26 @@
> -{ stdenv, buildGoPackage, consul-ui, fetchFromGitHub }:
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGo110Package rec {

if not, I don't understand where this identifier comes from :)
