From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentimestamps: 0.2.1 -> 0.3.0, opentimestamps-client: 0.5.1 -> 0.6.0
Date: Fri, 27 Apr 2018 17:07:04 +0000
Message-ID: <39599.rc184748598@nixpkgs.nixlore.dev>
In-Reply-To: <39599.patch.5c7b7c360be8@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev> <39599.patch.5c7b7c360be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599#discussion_r184748598
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentimestamps/default.nix b/pkgs/development/python-modules/opentimestamps/default.nix
> @@ -3,14 +3,14 @@
>  
>  buildPythonPackage rec {
>    name = "opentimestamps-${version}";
> -  version = "0.2.1";
> +  version = "0.3.0";
>    disabled = (!isPy3k);
>  
>    src = fetchFromGitHub {

If possible, please use `fetchPypi` instead.
