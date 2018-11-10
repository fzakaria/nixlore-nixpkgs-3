From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: 9.100.5 -> 9.200.4
Date: Sat, 10 Nov 2018 22:09:06 +0000
Message-ID: <50199.c437625252@nixpkgs.nixlore.dev>
In-Reply-To: <50199@nixpkgs.nixlore.dev>
References: <50199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50199#issuecomment-437625252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50199&attempt_id=3aea3e7a-3926-42b7-802e-4fcc4f019fed)

Attempted: gnss-sdr, openmolcas

Partial log (click to expand)
```
   used as include directory in directory /build/source/src/tests
   used as include directory in directory /build/source/src/tests
   used as include directory in directory /build/source/src/tests
   used as include directory in directory /build/source/src/tests

-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/8b0vq4rcxsljazfbw76raw8jw5xh42mr-gnss-sdr-0.0.9.drv' failed with exit code 1
error: build of '/nix/store/8b0vq4rcxsljazfbw76raw8jw5xh42mr-gnss-sdr-0.0.9.drv' failed
```
