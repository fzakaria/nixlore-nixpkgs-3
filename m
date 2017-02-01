From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: init at 4.8.0
Date: Wed, 01 Feb 2017 22:02:13 +0000
Message-ID: <22173.c276797193@nixpkgs.nixlore.dev>
In-Reply-To: <22173@nixpkgs.nixlore.dev>
References: <22173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22173#issuecomment-276797193
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build failed for me.
```
unpacking sources
unpacking source archive /nix/store/ikh7g99194iwbwkh0rw0qnd1fsq12b79-gcs-4.8.0-src
source root is gcs-4.8.0-src
patching sources
configuring
no configure script, doing nothing
building
Buildfile: /private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-gcs-4.8.0.drv-0/gcs-4.8.0-src/apple_stubs/build.xml

clean:

stubs:
    [mkdir] Created dir: /private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-gcs-4.8.0.drv-0/gcs-4.8.0-src/apple_stubs/ant_build
    [javac] Compiling 37 source files to /private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-gcs-4.8.0.drv-0/gcs-4.8.0-src/apple_stubs/ant_build
    [javac] javac: invalid target release: 1.8
    [javac] Usage: javac <options> <source files>
    [javac] use -help for a list of possible options

BUILD FAILED
/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-gcs-4.8.0.drv-0/gcs-4.8.0-src/apple_stubs/build.xml:20: Compile failed; see the compiler error output for details.

Total time: 0 seconds
builder for ‘/nix/store/da1hcq9w7ziawbzc7i5zd09a6ls5lw8q-gcs-4.8.0.drv’ failed with exit code 1
```
