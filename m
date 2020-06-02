From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reuse: 0.7.0 -> 0.11.0
Date: Tue, 02 Jun 2020 22:45:04 +0000
Message-ID: <88686.rc434215446@nixpkgs.nixlore.dev>
In-Reply-To: <88686.rc430291482@nixpkgs.nixlore.dev>
References: <88686@nixpkgs.nixlore.dev> <88686.rc430291482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88686#discussion_r434215446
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

Okay, but perhaps someone should have another look at this later.
