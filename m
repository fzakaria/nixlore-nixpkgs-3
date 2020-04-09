From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: 1.9.3 -> 1.9.4
Date: Thu, 09 Apr 2020 12:05:00 +0000
Message-ID: <84587.rc406156193@nixpkgs.nixlore.dev>
In-Reply-To: <84587.patch.f902068affef@nixpkgs.nixlore.dev>
References: <84587@nixpkgs.nixlore.dev> <84587.patch.f902068affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84587#discussion_r406156193
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -14,16 +14,17 @@
>  , zlib
>  }:
>  
> +with lib;

Why?
