From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.7-2017-04-01 -> 2.9.1-c
Date: Sun, 04 Jun 2017 21:53:07 +0000
Message-ID: <26376.rc120021912@nixpkgs.nixlore.dev>
In-Reply-To: <26376.patch.9caa9220a7f8@nixpkgs.nixlore.dev>
References: <26376@nixpkgs.nixlore.dev> <26376.patch.9caa9220a7f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26376#discussion_r120021912
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
> @@ -2,14 +2,14 @@
> [...]
>    name = "i3lock-color-${version}";
>  
>    src = fetchFromGitHub {
>      owner = "chrjguill";
>      repo = "i3lock-color";
> -    rev = "61f6428aedbe4829d3e0f51d137283c8aec1e206";
> -    sha256 = "0h4nzx46kcsp6b1i2lm9y4d1w1icrpvjl8g1h3wbpa5x4crh4703";
> +    rev = "28601feb7d55dd3e5cd6e7e4d2a0f6bb7bcdb045";

Consider using the release tag here.
