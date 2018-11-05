From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 23:30:17 +0000
Message-ID: <49769.rc230952972@nixpkgs.nixlore.dev>
In-Reply-To: <49769.rc230952132@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.rc230952132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230952972
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flent/http-getter.nix b/pkgs/applications/networking/flent/http-getter.nix
> @@ -2,8 +2,8 @@
>  , curl, pkgconfig }:

[Yessir!](https://nixos.org/nixpkgs/manual/#sec-package-naming)

>  If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
