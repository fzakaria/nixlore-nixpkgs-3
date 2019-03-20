From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Wed, 20 Mar 2019 19:33:39 +0000
Message-ID: <57611.rc267511566@nixpkgs.nixlore.dev>
In-Reply-To: <57611.rc267124899@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.rc267124899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267511566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
> @@ -22,7 +22,7 @@
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ]

It would have to be `pkgsBuildBuild.targetPackages.stdenv.cc`, so ehh hardly worth it for now.
