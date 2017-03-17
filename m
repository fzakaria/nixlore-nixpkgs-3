From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zeep: init at 1.1.0
Date: Fri, 17 Mar 2017 18:43:54 +0000
Message-ID: <23934.rc106720249@nixpkgs.nixlore.dev>
In-Reply-To: <23934.rc106467720@nixpkgs.nixlore.dev>
References: <23934@nixpkgs.nixlore.dev> <23934.rc106467720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23934#discussion_r106720249
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32014,6 +32014,40 @@ EOF
>    yenc = callPackage ../development/python-modules/yenc {
>    };
>  
> +  zeep = buildPythonPackage rec {

Thanks @Mic92 , sorry I didn't realise. I have pushed a new version. And tests now work with 2.7 (but not 3.5 - testtools dep).
