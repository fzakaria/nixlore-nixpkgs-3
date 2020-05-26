From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reuse: 0.7.0 -> 0.11.0
Date: Tue, 26 May 2020 09:50:11 +0000
Message-ID: <88686.rc430291482@nixpkgs.nixlore.dev>
In-Reply-To: <88686.patch.dde073abf8ae@nixpkgs.nixlore.dev>
References: <88686@nixpkgs.nixlore.dev> <88686.patch.dde073abf8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88686#discussion_r430291482
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/reuse/default.nix b/pkgs/tools/package-management/reuse/default.nix
> @@ -21,6 +21,7 @@ buildPythonApplication rec {
>      license-expression
>      requests
>      setuptools
> +    setuptools_scm

Perhaps all the Python libraries should be included on their own and not the whole `python3Packages` in the first line. This was already the case before, but could perhaps be changed.
