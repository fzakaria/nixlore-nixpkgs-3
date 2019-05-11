From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3cat init at 0.5
Date: Sat, 11 May 2019 20:42:15 +0000
Message-ID: <61107.rc283110879@nixpkgs.nixlore.dev>
In-Reply-To: <61107.patch.9e9996ad1a4f@nixpkgs.nixlore.dev>
References: <61107@nixpkgs.nixlore.dev> <61107.patch.9e9996ad1a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61107#discussion_r283110879
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23951,4 +23951,5 @@ in
>  
>    wasmtime = callPackage ../development/interpreters/wasmtime {};
>  
> +  mp3cat = callPackage ../tools/audio/mp3cat {};

This should be in the `### TOOLS` section, just before mp3fs
