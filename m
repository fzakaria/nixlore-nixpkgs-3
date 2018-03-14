From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.03.10 -> 2018.03.14
Date: Wed, 14 Mar 2018 19:56:13 +0000
Message-ID: <37003.rc174591040@nixpkgs.nixlore.dev>
In-Reply-To: <37003.rc174575724@nixpkgs.nixlore.dev>
References: <37003@nixpkgs.nixlore.dev> <37003.rc174575724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37003#discussion_r174591040
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
> @@ -16,11 +16,11 @@ with stdenv.lib;
>  buildPythonApplication rec {
>  
>    name = "youtube-dl-${version}";

You can drop the `name` and set `pname = "youtube-dl"`. This makes it easier to override the version.
