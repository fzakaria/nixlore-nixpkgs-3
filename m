From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Fri, 01 Oct 2021 19:39:46 +0000
Message-ID: <81172.rc720497604@nixpkgs.nixlore.dev>
In-Reply-To: <81172.patch.f898fde5860c@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.patch.f898fde5860c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r720497604
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -6,6 +6,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  ## Highlights {#sec-release-21.11-highlights}
>  
> +- `iptables` now use `nf_tables` backend.

I suppose this would sound better if either `use` would be replaced with `uses`, or alternatively, `the` would be inserted after `use`.
