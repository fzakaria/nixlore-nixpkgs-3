From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 20:24:20 +0000
Message-ID: <41375.rc192569550@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566888@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192569550
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libutempter/default.nix b/pkgs/development/libraries/libutempter/default.nix
> @@ -26,6 +27,17 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Interface for terminal emulators such as screen and xterm to record user sessions to utmp and wtmp files";
> +    longDescription = ''
> +    Requires a wrapper to work.

Ah, didn't think about non-NixOs users. You're right, thanks!
