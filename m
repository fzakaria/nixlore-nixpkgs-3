From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdigidoc: 3.10.1.1212 -> 3.10.4, libdigidocpp: 3.13.3.1365 -> 3.13.6, remove qdigidoc
Date: Thu, 21 Jun 2018 09:59:39 +0000
Message-ID: <42321.rc197077182@nixpkgs.nixlore.dev>
In-Reply-To: <42321.rc197070965@nixpkgs.nixlore.dev>
References: <42321@nixpkgs.nixlore.dev> <42321.rc197070965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42321#discussion_r197077182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4650,7 +4650,6 @@ with pkgs;
>    qastools = libsForQt5.callPackage ../tools/audio/qastools { };
>  
>    qesteidutil = libsForQt5.callPackage ../tools/security/qesteidutil { } ;
> -  qdigidoc = libsForQt5.callPackage ../tools/security/qdigidoc { } ;

Why should we spend time on evaluation of derivations that have not seen any updates since 2016? Also it removes a large patch from the channel.
