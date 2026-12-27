From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: add smoke test to passthru.tests
Date: Sun, 27 Dec 2026 03:53:22 +0000
Message-ID: <600512.rc5064353136@nixpkgs.nixlore.dev>
In-Reply-To: <600512.patch.0c6d25fe092b@nixpkgs.nixlore.dev>
References: <600512@nixpkgs.nixlore.dev> <600512.patch.0c6d25fe092b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600512#discussion_r5064353136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
> @@ -83,7 +83,19 @@ buildPythonPackage (finalAttrs: {
>      # bulk updater uses wrong tag
>      skipBulkUpdate = true;
>      tests = {
> -      inherit pygame-ce sage;

Why were these removed?
