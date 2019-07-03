From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] Staging next
Date: Wed, 03 Jul 2019 11:59:36 +0000
Message-ID: <64236.c508063232@nixpkgs.nixlore.dev>
In-Reply-To: <64236@nixpkgs.nixlore.dev>
References: <64236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64236#issuecomment-508063232
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automake fails
```
stripping (with command strip and flags -S) in /nix/store/67rfgwqzas6lrsymv0vinacbkmv57xzv-automake-1.15/bin 
checking for references to /build/ in /nix/store/67rfgwqzas6lrsymv0vinacbkmv57xzv-automake-1.15...
invalid ownership on file '/nix/store/67rfgwqzas6lrsymv0vinacbkmv57xzv-automake-1.15/bin/aclocal'
```
https://hydra.nixos.org/build/95671911

see https://github.com/NixOS/nixpkgs/issues/64126
