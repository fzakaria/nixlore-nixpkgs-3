From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: enable parallel building and use pname
Date: Fri, 24 May 2019 21:12:13 +0000
Message-ID: <62023.rc287516518@nixpkgs.nixlore.dev>
In-Reply-To: <62023.patch.2efcd23e1280@nixpkgs.nixlore.dev>
References: <62023@nixpkgs.nixlore.dev> <62023.patch.2efcd23e1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62023#discussion_r287516518
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
> @@ -40,26 +44,24 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "GNU dbm key/value database library";
> +    longDescription = ''

Just changing this to be a consistent 2-space indent; body is the same
