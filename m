From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] WIP: Python packages cleanup
Date: Sun, 29 Oct 2017 09:48:25 +0000
Message-ID: <30919.rc147575716@nixpkgs.nixlore.dev>
In-Reply-To: <30919.rc147574940@nixpkgs.nixlore.dev>
References: <30919@nixpkgs.nixlore.dev> <30919.rc147574940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30919#discussion_r147575716
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix b/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
> @@ -1,7 +1,12 @@
> -{stdenv, fetchurl, python27Packages, file }:
> +{ stdenv, fetchurl, python27Packages, file, pkgs }:

Right, I see. In any case, functions should preferably have exact arguments instead of package sets.
