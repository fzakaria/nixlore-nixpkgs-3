From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Thu, 30 Jan 2020 05:44:00 +0000
Message-ID: <60788.rc372768198@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r372768198
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source-unpatched.nix b/pkgs/servers/mastodon/source-unpatched.nix
> @@ -0,0 +1,9 @@
> +let
> +  pkgs = import <nixpkgs> {};

I did pretty much the same thing in #78810 to remove the reference to `<nixpkgs>`.
