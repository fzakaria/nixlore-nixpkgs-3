From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Tue, 19 May 2020 12:42:15 +0000
Message-ID: <88023.rc427270597@nixpkgs.nixlore.dev>
In-Reply-To: <88023.rc426999447@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev> <88023.rc426999447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#discussion_r427270597
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/qweechat/default.nix b/pkgs/applications/networking/irc/qweechat/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchFromGitHub, python27Packages }:
>  
>  python27Packages.buildPythonApplication rec {
> +  pname = "qweechat-unstable";
>    version = "2016-07-29";
> -  name = "qweechat-unstable-${version}";
>    namePrefix = "";

:+1:.
