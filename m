From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy: 1.3.3 -> 1.4.1 enable tests use github src
Date: Wed, 01 Jan 2020 04:40:48 +0000
Message-ID: <76755.rc362302494@nixpkgs.nixlore.dev>
In-Reply-To: <76755.rc362290416@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev> <76755.rc362290416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755#discussion_r362302494
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -35,11 +52,9 @@ buildPythonPackage rec {
>    enableParallelBuilding = true;
>  
>    checkPhase = ''
> -    runHook preCheck

I don't know the answer to your question. However, I did check that this breaks hooks even for python packages.
