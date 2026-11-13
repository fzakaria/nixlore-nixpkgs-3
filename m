From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.46.2/0.66b2
Date: Fri, 13 Nov 2026 16:41:27 +0000
Message-ID: <585167.rc4566029160@nixpkgs.nixlore.dev>
In-Reply-To: <585167.patch.c00289d1aa13@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev> <585167.patch.c00289d1aa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#discussion_r4566029160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113164127.ICj5UjJQyLqVrCqBfXAHvGh0V58UZ5npJnHdgJq9xlo@z>

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12914,10 +12918,6 @@ self: super: with self; {
>      callPackage ../development/python-modules/opentelemetry-instrumentation-asgi
>        { };
>  
> -  opentelemetry-instrumentation-botocore =

Please add an alias entry
