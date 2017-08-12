From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.2.22.0 -> 3.2.26.0
Date: Sat, 12 Aug 2017 09:08:20 +0000
Message-ID: <28181.rc132814252@nixpkgs.nixlore.dev>
In-Reply-To: <28181.patch.35a268795c5c@nixpkgs.nixlore.dev>
References: <28181@nixpkgs.nixlore.dev> <28181.patch.35a268795c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28181#discussion_r132814252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {

Should all files of emby be in `$out/bin`? It seems to me that only `$out/bin/MediaBrowser.Server.Mono` belongs here
