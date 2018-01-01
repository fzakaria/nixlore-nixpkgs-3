From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxterminal: init at 0.3.1
Date: Mon, 01 Jan 2018 22:58:58 +0000
Message-ID: <33240.rc159165538@nixpkgs.nixlore.dev>
In-Reply-To: <33240.patch.a5880ace7fbc@nixpkgs.nixlore.dev>
References: <33240@nixpkgs.nixlore.dev> <33240.patch.a5880ace7fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33240#discussion_r159165538
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -359,6 +359,10 @@ with pkgs;
>  
>    findXMLCatalogs = makeSetupHook { } ../build-support/setup-hooks/find-xml-catalogs.sh;
>  
> +  buildSingleXMLCatalog = makeSetupHook {

This now has a name parameter we should be using.
