From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Fri, 07 Jul 2017 13:20:18 +0000
Message-ID: <27094.rc126144265@nixpkgs.nixlore.dev>
In-Reply-To: <27094.rc125713090@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.rc125713090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r126144265
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -4,11 +4,11 @@ let
> [...]
>      pname = "buildbot-pkg";
> -    version = "0.9.7";
> +    version = "0.9.9.post1";
>  
>      src = pythonPackages.fetchPypi {
>        inherit pname version;
> -      sha256 = "0p351r10y42gwgxb2qg7xlsbhmnzdmqp6h4922l0yfii3pzmrdzv";
> +      sha256 = "0000000000000000000000000000000000000000000000000000";

If the lack of sdist is preventing this from going in, then let's just use wheels or tarballs from GitHub.
