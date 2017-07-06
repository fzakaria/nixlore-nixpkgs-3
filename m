From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Thu, 06 Jul 2017 23:27:34 +0000
Message-ID: <27094.rc126040761@nixpkgs.nixlore.dev>
In-Reply-To: <27094.rc125713338@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.rc125713338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r126040761
X-GitHub-Login: 0xABAB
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

 @nand0p I was talking about the only comment visible, which I suppose is not part of this PR, but still. 
` # NOTE: wheel is used due to buildbot circular dependency`
