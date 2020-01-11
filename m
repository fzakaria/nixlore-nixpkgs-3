From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs wide: fix problematic urls
Date: Sat, 11 Jan 2020 05:02:02 +0000
Message-ID: <77468.rc365500166@nixpkgs.nixlore.dev>
In-Reply-To: <77468.rc365417427@nixpkgs.nixlore.dev>
References: <77468@nixpkgs.nixlore.dev> <77468.rc365417427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77468#discussion_r365500166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Pygments/default.nix b/pkgs/development/python-modules/Pygments/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    meta = {
> -    homepage = http://pygments.org/;
> +    homepage = https://pygments.org/;

the quoting can also happen automatically by script, I'm not too concerned about it.
