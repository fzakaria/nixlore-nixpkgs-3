From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.djinn fails to build
Date: Tue, 26 Feb 2019 14:09:30 +0000
Message-ID: <56024.c467451900@nixpkgs.nixlore.dev>
In-Reply-To: <56024@nixpkgs.nixlore.dev>
References: <56024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56024#issuecomment-467451900
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh 
I get this when including djinn and `pkgs.haskell.packages.ghc822` and `pkgs.haskell.packages.ghc822.ghc` in my systemPackages: [https://0x0.st/z-LG.txt](https://0x0.st/z-LG.txt). 

Here is the `--show-trace` as well: [https://0x0.st/z-Lk.txt](https://0x0.st/z-Lk.txt).

I am also curious as to why theses packages did not appear in `nix search ghc`.
