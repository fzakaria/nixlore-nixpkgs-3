From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkb-switch: 1.3.1 -> 1.5.0
Date: Wed, 02 Jan 2019 21:19:11 +0000
Message-ID: <53213.rc244857459@nixpkgs.nixlore.dev>
In-Reply-To: <53213.patch.fd7361d0e8ea@nixpkgs.nixlore.dev>
References: <53213@nixpkgs.nixlore.dev> <53213.patch.fd7361d0e8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53213#discussion_r244857459
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkb-switch/default.nix b/pkgs/tools/X11/xkb-switch/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -  src = fetchgit {
> -    url = https://github.com/ierton/xkb-switch.git;
> -    rev = "351c84370ad0fa4aaaab9a32817859b1d5fb2a11";
> -    sha256 = "0ilj3amwidi7imjvi8hr62y7j8zl809r5xhs7kv816773x32gpxq";
> +  src = fetchFromGitHub {
> +    owner = "ierton";
> +    repo = "xkb-switch";
> +    rev = "da4ef22e362a0939556d20db50053ab631631adc";

This repo has tags https://github.com/ierton/xkb-switch/releases/tag/1.5.0
```suggestion
    rev = version;
```
