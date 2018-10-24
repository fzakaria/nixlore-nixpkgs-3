From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] pyarrow darwin debug
Date: Wed, 24 Oct 2018 18:10:20 +0000
Message-ID: <49055.c432768951@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055#issuecomment-432768951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49055&attempt_id=fbfcdfba-73ae-44b0-a840-f7dcf89ba567)

Attempted: python3Packages.pyarrow

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/3bbn9cwdw9hhm3f1vicnkv51hdc381yb-compiler-rt-5.0.2-dev/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/3bbn9cwdw9hhm3f1vicnkv51hdc381yb-compiler-rt-5.0.2-dev/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/d5jmx80825gx48dq15q1a16h71yi6l8b-openblas-0.3.3/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/d5jmx80825gx48dq15q1a16h71yi6l8b-openblas-0.3.3/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/include' [-Wunused-command-line-argument]
building of '/nix/store/5dm1i908szra6mr8bwwbhrv81isbcjx5-python3.6-scipy-1.1.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/cqcnfzagb9qyg42qhqggiwnavw3959xx-python3.6-pandas-0.23.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g0cnxwfnmcqmbl614djz94m80a6w0r04-python3.6-pyarrow-0.11.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/g0cnxwfnmcqmbl614djz94m80a6w0r04-python3.6-pyarrow-0.11.0.drv' failed
```
