From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] pythonPackages.stem: unmarked as broken
Date: Fri, 24 Apr 2020 00:06:22 +0000
Message-ID: <85896.rc414204270@nixpkgs.nixlore.dev>
In-Reply-To: <85896.rc414203718@nixpkgs.nixlore.dev>
References: <85896@nixpkgs.nixlore.dev> <85896.rc414203718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85896#discussion_r414204270
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stem/default.nix b/pkgs/development/python-modules/stem/default.nix
> @@ -26,6 +26,5 @@ buildPythonPackage rec {
>      homepage = https://stem.torproject.org/;

this change was already introduced in the master branch,
plus there was also a version bump.

I think it would be cleaner to cherrypick those changes from there
