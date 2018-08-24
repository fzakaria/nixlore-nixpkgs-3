From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.2 -> 1.10.3
Date: Fri, 24 Aug 2018 11:17:25 +0000
Message-ID: <45572.c415729721@nixpkgs.nixlore.dev>
In-Reply-To: <45572@nixpkgs.nixlore.dev>
References: <45572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45572#issuecomment-415729721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45572&attempt_id=7ea5f361-034f-4274-b1cf-e58a6278f65c)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-hdf5-1.10.3.drv-0/hdf5-1.10.3/examples'
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3/lib  /nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3/bin
patching script interpreter paths in /nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3
/nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/8fn8d1vzw88zm8543rs236n74cxl0drw-hdf5-1.10.3
```
