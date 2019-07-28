From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Sun, 28 Jul 2019 23:39:03 +0000
Message-ID: <64321.rc308024048@nixpkgs.nixlore.dev>
In-Reply-To: <64321.rc307995087@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.rc307995087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r308024048
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -346,6 +346,8 @@ in {
>  
>    clustershell = callPackage ../development/python-modules/clustershell { };
>  
> +  CNVkit = callPackage ../applications/science/biology/cnvkit { };

It's not clear to me, CNVkit is the application and cnvlib the underlying python module. My intention was to package CNVkit as an application rather than cnvlib as a module. Happy to move it to python-modules if you think this is more appropriate.
