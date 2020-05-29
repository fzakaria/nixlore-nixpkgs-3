From: "ethulhu" <ethulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reuse: 0.7.0 -> 0.11.0
Date: Fri, 29 May 2020 22:02:49 +0000
Message-ID: <88686.rc432759296@nixpkgs.nixlore.dev>
In-Reply-To: <88686.rc430291482@nixpkgs.nixlore.dev>
References: <88686@nixpkgs.nixlore.dev> <88686.rc430291482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88686#discussion_r432759296
X-GitHub-Login: ethulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/reuse/default.nix b/pkgs/tools/package-management/reuse/default.nix
> @@ -21,6 +21,7 @@ buildPythonApplication rec {
>      license-expression
>      requests
>      setuptools
> +    setuptools_scm

This PR is just the version bump; I would prefer to keep it single-purpose.
