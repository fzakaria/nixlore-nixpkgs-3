From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: 1.12.0 -> 1.13.0
Date: Sun, 17 Nov 2019 08:35:04 +0000
Message-ID: <73491.rc347123871@nixpkgs.nixlore.dev>
In-Reply-To: <73491.rc347121444@nixpkgs.nixlore.dev>
References: <73491@nixpkgs.nixlore.dev> <73491.rc347121444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73491#discussion_r347123871
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -1,11 +1,18 @@
>  { stdenv, fetchFromGitHub, which
> -, withPython ? true, python
> -, withPHP72 ? true, php72
> -, withPHP73 ? false, php73
> -, withPerl ? true, perl
> +, ncurses
> +, withPython27 ? true, python27

Thanks, fixed.
