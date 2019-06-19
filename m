From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Symlink backwards-compabible `vscodium` executable
Date: Wed, 19 Jun 2019 14:05:24 +0000
Message-ID: <63522.rc295316279@nixpkgs.nixlore.dev>
In-Reply-To: <63522.rc295313345@nixpkgs.nixlore.dev>
References: <63522@nixpkgs.nixlore.dev> <63522.rc295313345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63522#discussion_r295316279
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -376,5 +376,4 @@ rec {
>  
>    # Copy a list of paths to the Nix store.
>    copyPathsToStore = builtins.map copyPathToStore;
> -

Yeah, dirty tree, I'll undo that
