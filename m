From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Fri, 10 Aug 2018 21:53:38 +0000
Message-ID: <44884.rc209393425@nixpkgs.nixlore.dev>
In-Reply-To: <44884.patch.8b6356dfdfea@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.patch.8b6356dfdfea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r209393425
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin

It would be nice to quote these: `mkdir -p "$out/bin"`. In theory there might be spaces in a custom nix store path and in general quoting variables is just always safer.
