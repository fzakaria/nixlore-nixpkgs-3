From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Tue, 10 Jul 2018 21:07:36 +0000
Message-ID: <43278.rc201495155@nixpkgs.nixlore.dev>
In-Reply-To: <43278.patch.90c05e974f51@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev> <43278.patch.90c05e974f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#discussion_r201495155
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kail/default.nix b/pkgs/tools/networking/kail/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.6.0";
> +
> +  goPackagePath = "github.com/boz/kail";
> +
> +  src = fetchFromGitHub {
> +    owner = "boz";
> +    repo = "kail";
> +    rev = "v0.6.0";

`rev = "v${version}"`
