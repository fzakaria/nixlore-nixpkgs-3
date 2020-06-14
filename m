From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Sun, 14 Jun 2020 21:45:12 +0000
Message-ID: <85189.rc439870579@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc407838384@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc407838384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r439870579
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8181,14 +8180,6 @@ in
>      stripped = false;
>    }));
>  
> -  libstdcxxHook = makeSetupHook

I am not sure what should be aliased?
