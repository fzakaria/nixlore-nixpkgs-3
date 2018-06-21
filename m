From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdigidoc: 3.10.1.1212 -> 3.10.4, libdigidocpp: 3.13.3.1365 -> 3.13.6, remove qdigidoc
Date: Thu, 21 Jun 2018 09:38:52 +0000
Message-ID: <42321.rc197070965@nixpkgs.nixlore.dev>
In-Reply-To: <42321.patch.620af18134bc@nixpkgs.nixlore.dev>
References: <42321@nixpkgs.nixlore.dev> <42321.patch.620af18134bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42321#discussion_r197070965
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4650,7 +4650,6 @@ with pkgs;
>    qastools = libsForQt5.callPackage ../tools/audio/qastools { };
>  
>    qesteidutil = libsForQt5.callPackage ../tools/security/qesteidutil { } ;
> -  qdigidoc = libsForQt5.callPackage ../tools/security/qdigidoc { } ;

I think it's better to mark it as broken instead of removing.
