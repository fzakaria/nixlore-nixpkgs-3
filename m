From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ios-sdk-pkgs: Init from iOS SDK from XCode
Date: Sun, 29 Apr 2018 18:06:32 +0000
Message-ID: <39172.rc184890452@nixpkgs.nixlore.dev>
In-Reply-To: <39172.patch.ef3db7d14c90@nixpkgs.nixlore.dev>
References: <39172@nixpkgs.nixlore.dev> <39172.patch.ef3db7d14c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39172#discussion_r184890452
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/ios-cross/default.nix b/pkgs/os-specific/darwin/ios-cross/default.nix
> @@ -1,61 +0,0 @@
> [...]
> -, coreutils
> -, gnugrep
> -, buildPackages
> -, hostPlatform
> -, targetPlatform
> -}:
> -
> -/* As of this writing, known-good prefix/arch/simulator triples:

@elvishjerricco can you update `lib/systems/examples.nix` based on this? I tried to do it on my phone but GitHub makes it too hard.
