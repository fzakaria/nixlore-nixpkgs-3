From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.EdisonCore: Unbreak
Date: Thu, 12 Mar 2020 05:08:40 +0000
Message-ID: <82360.rc391403874@nixpkgs.nixlore.dev>
In-Reply-To: <82360.rc391364417@nixpkgs.nixlore.dev>
References: <82360@nixpkgs.nixlore.dev> <82360.rc391364417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82360#discussion_r391403874
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1476,4 +1476,22 @@ self: super: {
>  
>    persistent-mysql = dontCheck super.persistent-mysql;
>  
> +  EdisonAPI = appendPatch super.EdisonAPI (pkgs.fetchpatch {

Sure, added.
