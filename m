From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopkgs: init at 2017-12-29
Date: Tue, 13 Feb 2018 18:18:41 +0000
Message-ID: <33430.rc167954639@nixpkgs.nixlore.dev>
In-Reply-To: <33430.patch.8cf568481419@nixpkgs.nixlore.dev>
References: <33430@nixpkgs.nixlore.dev> <33430.patch.8cf568481419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33430#discussion_r167954639
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gopkgs/default.nix b/pkgs/development/tools/gopkgs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "gopkgs-${version}";
> +  version = "unstable-2017-12-29";
> +  rev = "b2ea2ecd37740e6ce0e020317d90c729aab4dc6d";
> +
> +  goPackagePath = "github.com/uudashr/gopkgs";
> +  goDeps = ./deps.nix;
> +
> +  src = fetchgit {

Can you use fetchFromGitHub?
