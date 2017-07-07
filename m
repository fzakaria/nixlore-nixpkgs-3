From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Fri, 07 Jul 2017 08:47:18 +0000
Message-ID: <27094.rc126097843@nixpkgs.nixlore.dev>
In-Reply-To: <27094.rc125713338@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.rc125713338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r126097843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -25,14 +25,14 @@ in {
>    www = pythonPackages.buildPythonPackage rec {
>      name = "${pname}-${version}";
>      pname = "buildbot_www";
> -    version = "0.9.7";
> +    version = "0.9.9.post1";
>  
>      # NOTE: wheel is used due to buildbot circular dependency

Please change your tone in pull request reviews. This is not the linux ml. The semantics of `format` is documented in `buildPythonPackage`.
