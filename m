From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Thu, 18 Nov 2021 22:42:03 +0000
Message-ID: <73564.rc752680925@nixpkgs.nixlore.dev>
In-Reply-To: <73564.rc531482493@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.rc531482493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r752680925
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
> @@ -0,0 +1,74 @@
> +{ stdenv, fetchurl, lib

Thanks.  In light of recent RFC or whatever on not using stdenv.lib I think this is preferred now so will leave as-is.
