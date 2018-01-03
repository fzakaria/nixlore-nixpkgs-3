From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell infra, ghc: Start to fix cross compilation without changing hashes
Date: Wed, 03 Jan 2018 06:21:33 +0000
Message-ID: <33358.rc159365581@nixpkgs.nixlore.dev>
In-Reply-To: <33358@nixpkgs.nixlore.dev>
References: <33358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33358#discussion_r159365581
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -41,6 +41,7 @@ let
>      libtool = nativePlatforms;
>      libunistring = nativePlatforms;
>      windows.wxMSW = nativePlatforms;
> +    windows.mingw_w64_pthreads = nativePlatforms;

This is a function of GitHub's lousy diff algorithm. It is not part of #33358.
