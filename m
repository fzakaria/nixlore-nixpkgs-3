From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dat-fox-helper: init at 0.2.1
Date: Thu, 11 Feb 2021 15:38:29 +0000
Message-ID: <84791.rc574601520@nixpkgs.nixlore.dev>
In-Reply-To: <84791.patch.8bd613e591f0@nixpkgs.nixlore.dev>
References: <84791@nixpkgs.nixlore.dev> <84791.patch.8bd613e591f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84791#discussion_r574601520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -29,6 +29,22 @@ nodePackages // {
>      buildInputs = [ nodePackages.node-gyp-build pkgs.libtool pkgs.autoconf pkgs.automake ];
>    };
>  
> +  dat-fox-helper = nodePackages."dat-fox-helper-git://github.com/sammacbeth/dat-fox-helper#v0.2.1 ".override {

I am not sure if this flake like syntax is allowed in nixpkgs.
