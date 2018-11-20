From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 14:25:14 +0000
Message-ID: <50810.rc235021602@nixpkgs.nixlore.dev>
In-Reply-To: <50810.rc234854147@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev> <50810.rc234854147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#discussion_r235021602
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/termonad/default.nix b/pkgs/shells/termonad/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, ghcWithPackages, makeWrapper, packages }:

I want to avoid people pulling in packages they don't need.
If you need colour and lens, you know it and can add them :)
I'll default to an empty list.
