From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tensorflowcudnn
Date: Mon, 24 Oct 2016 21:43:04 +0000
Message-ID: <19701.rc84790368@nixpkgs.nixlore.dev>
In-Reply-To: <19701.rc84293654@nixpkgs.nixlore.dev>
References: <19701@nixpkgs.nixlore.dev> <19701.rc84293654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19701#discussion_r84790368
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14066,11 +14066,11 @@ in modules // {
>    };
>  
>    mock = buildPythonPackage (rec {
> -    name = "mock-1.3.0";
> +    name = "mock-2.0.0";

OK, build finished, and I restarted a few times to make sure I got a stable point. I now get these errors:

https://gist.github.com/teh/d1d4fe3bcae794581abea0d6adbaf329

But bizarrely when I pick out individual ones they build fine. Do you have any way of approaching this? I could of course add `mock-2_0_0` but at some point we probably have to make the jump, no?
