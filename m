From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentimestamps: 0.2.1 -> 0.3.0, opentimestamps-client: 0.5.1 -> 0.6.0
Date: Fri, 27 Apr 2018 17:07:12 +0000
Message-ID: <39599.rc184748640@nixpkgs.nixlore.dev>
In-Reply-To: <39599.patch.4e79f2fb42e5@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev> <39599.patch.4e79f2fb42e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599#discussion_r184748640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentimestamps-client/default.nix b/pkgs/tools/misc/opentimestamps-client/default.nix
> @@ -1,19 +1,19 @@
>  { lib, buildPythonApplication, fetchFromGitHub, isPy3k
> -, opentimestamps, GitPython, pysocks }:
> +, opentimestamps, appdirs, GitPython, pysocks }:
>  
>  buildPythonApplication rec {
>    name = "opentimestamps-client-${version}";

`pname`
