From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SVGTikz: Init at 0.2
Date: Wed, 10 Apr 2019 15:11:21 +0000
Message-ID: <59207.rc274013158@nixpkgs.nixlore.dev>
In-Reply-To: <59207.patch.da4a4ab4554e@nixpkgs.nixlore.dev>
References: <59207@nixpkgs.nixlore.dev> <59207.patch.da4a4ab4554e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59207#discussion_r274013158
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8237,6 +8237,8 @@ in
>  
>    svg2tikz = python27Packages.svg2tikz;
>  
> +  svg-tikz = (callPackage ../tools/typesetting/svg2tikz {}).svg_tikz {};

This path doesn't appear to exist. :)
