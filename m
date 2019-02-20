From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddgr: 1.1 -> 1.6
Date: Wed, 20 Feb 2019 21:57:23 +0000
Message-ID: <56100.rc258694458@nixpkgs.nixlore.dev>
In-Reply-To: <56100.rc258664115@nixpkgs.nixlore.dev>
References: <56100@nixpkgs.nixlore.dev> <56100.rc258664115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56100#discussion_r258694458
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ddgr/default.nix b/pkgs/applications/misc/ddgr/default.nix
> @@ -1,29 +1,17 @@
>  {stdenv, fetchpatch, fetchFromGitHub, python3Packages}:

I thought about making this change, but I thought that keeping the argument passed in as `python3Packages` might help avoid breakage of anyone manually passing arguments into this derivation. It's also possible that I'm mistaken. Happy to make the change if that's desired.
