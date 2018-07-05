From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: 0.10.0 -> 0.11.4
Date: Thu, 05 Jul 2018 06:24:01 +0000
Message-ID: <43050.rc200243095@nixpkgs.nixlore.dev>
In-Reply-To: <43050.patch.1e75b206a754@nixpkgs.nixlore.dev>
References: <43050@nixpkgs.nixlore.dev> <43050.patch.1e75b206a754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43050#discussion_r200243095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
> @@ -5,20 +5,20 @@ let
>  
>  in pythonPackages.buildPythonApplication rec {
>    name = "coursera-dl-${version}";

Please specify `pname` instead.
