From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 0.97-219 -> 0.98-84
Date: Mon, 11 May 2020 16:18:11 +0000
Message-ID: <87591.rc423158026@nixpkgs.nixlore.dev>
In-Reply-To: <87591.patch.365655ba954c@nixpkgs.nixlore.dev>
References: <87591@nixpkgs.nixlore.dev> <87591.patch.365655ba954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87591#discussion_r423158026
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -2,23 +2,23 @@
>  
>  buildGoModule rec {
>    pname = "tailscale";
> -  version = "0.97-219";
> +  version = "0.98-84";

This package should probably follow Tailscale "stable" releases, not the "often broken" unstable track. The stable version is listed at the bottom of https://pkgs.tailscale.com/stable . This should be `0.98-0`, with a checkout rev of 9467acda8407490ce57d553ddc733dca728313dc.
