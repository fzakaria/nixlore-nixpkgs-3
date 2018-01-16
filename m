From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:46:23 +0000
Message-ID: <33903.rc161689560@nixpkgs.nixlore.dev>
In-Reply-To: <33903.patch.72a8a475ea43@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.patch.72a8a475ea43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161689560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -203,6 +203,9 @@ with pkgs;
>  
>    fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
>  
> +  gitRepoToName = callPackage ../build-support/fetchgit/gitrepotoname.nix { };
> +

Spurious empty line.
