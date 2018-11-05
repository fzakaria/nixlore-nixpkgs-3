From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 23:25:54 +0000
Message-ID: <49769.rc230952132@nixpkgs.nixlore.dev>
In-Reply-To: <49769.patch.1c69e58e61a2@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.patch.1c69e58e61a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230952132
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flent/http-getter.nix b/pkgs/applications/networking/flent/http-getter.nix
> @@ -2,8 +2,8 @@
>  , curl, pkgconfig }:

Is it documented that, when you're using an unreleased version of some software, that `version` should be `unstable-YY-mm-dd`? 

I was told that it should just be the date, in that format, of the rev.
