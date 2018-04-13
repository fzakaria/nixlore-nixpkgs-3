From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.9.2-r1 -> 3.22.0-r1
Date: Fri, 13 Apr 2018 10:27:07 +0000
Message-ID: <38892.rc181347834@nixpkgs.nixlore.dev>
In-Reply-To: <38892.rc181317595@nixpkgs.nixlore.dev>
References: <38892@nixpkgs.nixlore.dev> <38892.rc181317595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38892#discussion_r181347834
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -1,24 +1,24 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "dab96fd164dde9e59f7f27228291498217fa0e74048e2c08c7059d7e39589270";
> +  src = fetchFromGitHub {
> +    owner = "rogerbinns";
> +    repo = "apsw";
> +    rev = "${version}";

Done
