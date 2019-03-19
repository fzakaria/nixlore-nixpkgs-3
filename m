From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Tue, 19 Mar 2019 22:35:36 +0000
Message-ID: <57611.rc267124899@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.655a29ff9ccf@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.655a29ff9ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267124899
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
> @@ -22,7 +22,7 @@
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ]

Should pkgsBuildBuild be used here?
