From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 22:18:26 +0000
Message-ID: <50851.rc235190107@nixpkgs.nixlore.dev>
In-Reply-To: <50851.rc235189122@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.rc235189122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235190107
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  enableParallelBuilding = true ;

Oh, I missed that! Good to know for sure, thanks!
