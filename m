From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multimc: 0.5.1 -> 0.6.1
Date: Tue, 20 Feb 2018 14:28:53 +0000
Message-ID: <35221.rc169334364@nixpkgs.nixlore.dev>
In-Reply-To: <35221.patch.ad71b24d0765@nixpkgs.nixlore.dev>
References: <35221@nixpkgs.nixlore.dev> <35221.patch.ad71b24d0765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35221#discussion_r169334364
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -1,46 +1,23 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "MultiMC";
>      repo = "MultiMC5";
> -    rev = "0.5.1";
> -    sha256 = "0wmlnwcq3gxrbmc53j96aa64pp1kmnlxiifhzngcb5kfmbbc8a20";
> +    rev = version;
> +    sha256 = "0glsf4vfir8w24bpinf3cx2ninrcp7hpq9cl463wl78dvqfg47kx";
> +    fetchSubmodules = true;

:+1: Pretty sure this is what solved the issue I was having :D
