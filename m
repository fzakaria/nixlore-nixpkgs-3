From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Fri, 05 Jul 2019 05:11:35 +0000
Message-ID: <64321.rc300542772@nixpkgs.nixlore.dev>
In-Reply-To: <64321.rc300530346@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.rc300530346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r300542772
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cnvkit/default.nix b/pkgs/applications/science/biology/cnvkit/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, pysam
> +, future
> +, pillow
> +, pomegranate
> +}:
> +
> +let
> +  pyfaidx = buildPythonPackage rec {

Moved to new python development module.
