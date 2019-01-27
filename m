From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:25:22 +0000
Message-ID: <54659.rc251223894@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d16e0f8dc3b6@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d16e0f8dc3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251223894
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -261,78 +261,15 @@ in
>  
>    fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
>  
> -  fetchFromGitHub = {

:+1:
