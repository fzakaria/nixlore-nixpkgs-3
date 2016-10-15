From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: init at 0.7.0
Date: Sat, 15 Oct 2016 19:47:30 +0000
Message-ID: <19491.rc83539037@nixpkgs.nixlore.dev>
In-Reply-To: <19491@nixpkgs.nixlore.dev>
References: <19491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19491#discussion_r83539037
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, fetchFromGitHub, php, phpPackages }:

this should be not then part of this commit.
