From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-outline: init at 2017-08-04
Date: Tue, 13 Feb 2018 18:10:56 +0000
Message-ID: <33428.rc167952635@nixpkgs.nixlore.dev>
In-Reply-To: <33428.patch.5c410b94b5b9@nixpkgs.nixlore.dev>
References: <33428@nixpkgs.nixlore.dev> <33428.patch.5c410b94b5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33428#discussion_r167952635
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-outline/default.nix b/pkgs/development/tools/go-outline/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "go-outline-${version}";
> +  version = "unstable-2017-08-04";
> +  rev = "9e9d089bb61a5ce4f8e0c8d8dc5b4e41b0e02a48";
> +
> +  goPackagePath = "github.com/ramya-rao-a/go-outline";
> +  goDeps = ./deps.nix;
> +
> +  src = fetchgit {

Can you use fetchFromGitHub?
https://nixos.org/nixpkgs/manual/#sec-sources
