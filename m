From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.16.1 -> 1.16.3
Date: Thu, 06 Sep 2018 21:05:23 +0000
Message-ID: <46204.c419241063@nixpkgs.nixlore.dev>
In-Reply-To: <46204@nixpkgs.nixlore.dev>
References: <46204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46204#issuecomment-419241063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46204&attempt_id=dd1bb67b-aa19-4159-9aef-a88364c65af9)

Attempted: qtox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mr47dpmy7k0in96385hrqygmb6zh38mx-qtox-1.16.3
shrinking /nix/store/mr47dpmy7k0in96385hrqygmb6zh38mx-qtox-1.16.3/bin/qtox
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mr47dpmy7k0in96385hrqygmb6zh38mx-qtox-1.16.3/bin
patching script interpreter paths in /nix/store/mr47dpmy7k0in96385hrqygmb6zh38mx-qtox-1.16.3
checking for references to /build in /nix/store/mr47dpmy7k0in96385hrqygmb6zh38mx-qtox-1.16.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/mr47dpmy7k0in96385hrqygmb6zh38mx-qtox-1.16.3
```
