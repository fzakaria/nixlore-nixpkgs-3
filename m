From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flent: init at 1.2.2
Date: Mon, 14 May 2018 15:42:56 +0000
Message-ID: <40506.rc188002144@nixpkgs.nixlore.dev>
In-Reply-To: <40506.patch.b14f809bb101@nixpkgs.nixlore.dev>
References: <40506@nixpkgs.nixlore.dev> <40506.patch.b14f809bb101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40506#discussion_r188002144
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2332,6 +2332,10 @@ with pkgs;
>  
>    flashrom = callPackage ../tools/misc/flashrom { };
>  
> +  flent = callPackage ../applications/networking/flent {

you can use python3Packages.callPackage instead and it will pass the correct parameters without you expliciting matplolib & co.
