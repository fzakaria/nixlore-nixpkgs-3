From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add documentation for recent permitUserSite change
Date: Tue, 14 May 2019 19:07:03 +0000
Message-ID: <61502.rc283955464@nixpkgs.nixlore.dev>
In-Reply-To: <61502.patch.5f6df2999382@nixpkgs.nixlore.dev>
References: <61502@nixpkgs.nixlore.dev> <61502.patch.5f6df2999382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61502#discussion_r283955464
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -594,6 +594,7 @@ All parameters from `stdenv.mkDerivation` function are still supported. The foll
>  * `catchConflicts ? true`: If `true`, abort package build if a package name appears more than once in dependency tree. Default is `true`.
>  * `disabled` ? false: If `true`, package is not build for the particular Python interpreter version.
>  * `dontWrapPythonPrograms ? false`: Skip wrapping of python programs.
> +* `permitUserSite ? false`: Skip setting the PYTHONNOUSERSITE environment variable in wrapped programs.

use backticks, `PYTHONNOUSERSITE`
