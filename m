From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] axis2: 1.6.4 -> 1.7.9
Date: Tue, 20 Nov 2018 20:13:29 +0000
Message-ID: <50805.c440414268@nixpkgs.nixlore.dev>
In-Reply-To: <50805@nixpkgs.nixlore.dev>
References: <50805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50805#issuecomment-440414268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50805&attempt_id=dac3d19a-3d85-4d7b-925c-3ff62fa70612)

Attempted: DisnixWebService

Partial log (click to expand)
```
    [javac] Note: Some input files use unchecked or unsafe operations.
    [javac] Note: Recompile with -Xlint:unchecked for details.
    [javac] 2 errors

BUILD FAILED
/build/DisnixWebService-0.8/build.xml:41: Compile failed; see the compiler error output for details.

Total time: 1 second
builder for '/nix/store/daavyfivz66i86iwqnnmffpl9fcqgk2r-DisnixWebService-0.8.drv' failed with exit code 1
error: build of '/nix/store/daavyfivz66i86iwqnnmffpl9fcqgk2r-DisnixWebService-0.8.drv' failed
```
