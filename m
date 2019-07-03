From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smimesign: init at v0.0.13
Date: Wed, 03 Jul 2019 07:52:58 +0000
Message-ID: <64163.rc299821039@nixpkgs.nixlore.dev>
In-Reply-To: <64163.r257314677@nixpkgs.nixlore.dev>
References: <64163@nixpkgs.nixlore.dev> <64163.r257314677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64163#discussion_r299821039
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -78,5 +78,4 @@ in
>    darling = callPackage ../os-specific/darwin/darling/default.nix { };
>  
>    libtapi = callPackage ../os-specific/darwin/libtapi {};
> -

Ne need to touch this file, please remove this diff from the PR.
