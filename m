From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-cache: 1.4.0 -> 1.4.0
Date: Thu, 31 Dec 2026 13:52:46 +0000
Message-ID: <609832.rc5109685347@nixpkgs.nixlore.dev>
In-Reply-To: <609832.patch.a51b19e9d00e@nixpkgs.nixlore.dev>
References: <609832@nixpkgs.nixlore.dev> <609832.patch.a51b19e9d00e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609832#discussion_r5109685347
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
> @@ -31,25 +30,16 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "requests-cache";
> -  version = "1.3.3";

PR title says 1.4.0 -> 1.4.0?  Otherwise LGTM.
