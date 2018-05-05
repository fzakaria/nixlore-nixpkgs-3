From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python.pkgs: pip 9.0.3 -> 10.0.1
Date: Sat, 05 May 2018 06:18:58 +0000
Message-ID: <38939.c386783099@nixpkgs.nixlore.dev>
In-Reply-To: <38939@nixpkgs.nixlore.dev>
References: <38939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38939#issuecomment-386783099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38939&attempt_id=95425d9e-0557-4c71-849b-c780e84e7554)

Attempted: python

Partial log (click to expand)
```
cannot build derivation '/nix/store/p6djkq96zj22iyz2b3pggbydgygl9m3w-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c67d31a2qpk66asl2l6d3jbrxmnsbgid-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g1mpds3cx8248pv8xznzljnk38fd2g4b-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rjmm60jf3d39yli662ax5j65sqnj28a2-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/21hvjwk2lasp49p7awsq9ypcpw1xvvry-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/p3m2gg2shbk78k4bw4inmnq14yhvhwr1-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/f5qxdm83mi8kb24b7jyzpnjwbl20rpas-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rb6x38f99y6sk6l2z20116pya2dr5jln-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/s0v039a3lra1znddgn0xir1ki25bjs1j-python-2.7.14.drv': 15 dependencies couldn't be built
error: build of '/nix/store/s0v039a3lra1znddgn0xir1ki25bjs1j-python-2.7.14.drv' failed
```
