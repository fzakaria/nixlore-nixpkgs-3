From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: use gcc7 instead of gcc8
Date: Thu, 17 May 2018 21:05:59 +0000
Message-ID: <40704.c390011456@nixpkgs.nixlore.dev>
In-Reply-To: <40704@nixpkgs.nixlore.dev>
References: <40704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40704#issuecomment-390011456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40704&attempt_id=784e220c-4358-4b52-9eab-70d1e64ff7b3)

Attempted: hdf5

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/lib  /nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/bin
patching script interpreter paths in /nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/sh"
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/share/hdf5_examples/hl/run-hl-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/sh"
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/share/hdf5_examples/hl/c/run-hlc-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/sh"
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/sh"
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/sh"
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2...
/nix/store/l2cvmvaz0zqcryvggvncvwhh8fh2fjxw-hdf5-1.10.2
```
