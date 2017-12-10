From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring back multiple output for binaries
Date: Sun, 10 Dec 2017 11:16:16 +0000
Message-ID: <32082.c350541007@nixpkgs.nixlore.dev>
In-Reply-To: <32082@nixpkgs.nixlore.dev>
References: <32082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32082#issuecomment-350541007
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I have fixed ghcWithPackages and a few linux build failures.

What is left is:

- [x] ghcWithPackages
- [x] hevm
- [x] ghcjsHEAD 
- [x] agda-prelude 
- [x] happy on darwin
- [ ] cabal2nix postInstall fixes
- [x] tests
