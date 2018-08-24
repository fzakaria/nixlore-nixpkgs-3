From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.2 -> 1.10.3
Date: Fri, 24 Aug 2018 11:16:34 +0000
Message-ID: <45572.c415729554@nixpkgs.nixlore.dev>
In-Reply-To: <45572@nixpkgs.nixlore.dev>
References: <45572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45572#issuecomment-415729554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45572&attempt_id=f4580910-4900-4d7e-be07-9cf2615ba811)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
shrinking /nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/bin/h5diff
shrinking /nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/lib/libhdf5.so.103.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/lib  /nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/bin
patching script interpreter paths in /nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3
/nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/djpwjddqkqg99jf5nh8xxz8sv1p8xxr8-hdf5-1.10.3...
```
