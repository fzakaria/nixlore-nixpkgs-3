From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ios-sdk-pkgs: Init from iOS SDK from XCode
Date: Sun, 29 Apr 2018 18:15:32 +0000
Message-ID: <39172.rc184890665@nixpkgs.nixlore.dev>
In-Reply-To: <39172.rc184890452@nixpkgs.nixlore.dev>
References: <39172@nixpkgs.nixlore.dev> <39172.rc184890452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39172#discussion_r184890665
X-GitHub-Login: ElvishJerricco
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

I'm not actually sure what `crossSystem` is supposed to look like for this.
