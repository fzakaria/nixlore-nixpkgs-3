From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Fri, 30 Oct 2026 03:33:12 +0000
Message-ID: <580618.rc4420188019@nixpkgs.nixlore.dev>
In-Reply-To: <580618.patch.2be9321fe439@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev> <580618.patch.2be9321fe439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#discussion_r4420188019
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030033312.hX4dTEXIkbPGdaC9JBuRCG13dMPymQJsp72gdhgEiKw@z>

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -1,11 +1,11 @@
>  {
> -  buildGoModule,
> +  buildGo127Module,

This part of the code is now rust. See https://github.com/goauthentik/authentik/blob/version-2026.8/lifecycle/container/proxy.Dockerfile
