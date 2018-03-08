From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: build with gcc6
Date: Thu, 08 Mar 2018 22:40:46 +0000
Message-ID: <36515.rc173315607@nixpkgs.nixlore.dev>
In-Reply-To: <36515.rc173314268@nixpkgs.nixlore.dev>
References: <36515@nixpkgs.nixlore.dev> <36515.rc173314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36515#discussion_r173315607
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11586,6 +11586,7 @@ with pkgs;
>      inherit (python2Packages) python gyp;
>      cctools = darwin.cctools;
>      icu = icu58; # v8-5.4.232 fails against icu4c-59.1
> +    stdenv = overrideCC stdenv gcc6;

sure, will do
