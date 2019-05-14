From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add documentation for recent permitUserSite change
Date: Tue, 14 May 2019 19:07:09 +0000
Message-ID: <61502.rc283955506@nixpkgs.nixlore.dev>
In-Reply-To: <61502.patch.5f6df2999382@nixpkgs.nixlore.dev>
References: <61502@nixpkgs.nixlore.dev> <61502.patch.5f6df2999382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61502#discussion_r283955506
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -756,6 +757,7 @@ specified packages in its path.
>  * `extraLibs`: List of packages installed inside the environment.
>  * `postBuild`: Shell command executed after the build of environment.
>  * `ignoreCollisions`: Ignore file collisions inside the environment (default is `false`).
> +* `permitUserSite`: Skip setting the PYTHONNOUSERSITE environment variable in wrapped binaries in the environment.

same
