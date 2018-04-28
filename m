From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 20:50:10 +0000
Message-ID: <39660.c385204518@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#issuecomment-385204518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39660&attempt_id=8d6c8497-8eab-4ef2-9b84-40ca81bb481b)

Attempted: python2.pkgs.pymc3, python3.pkgs.pymc3

Partial log (click to expand)
```
../../nix/store/ky7ygianva07b30vg7vp4n2i398msaf2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/indexing/test_partial.py . [ 56%]
..........                                                               [ 56%]
../../nix/store/ky7ygianva07b30vg7vp4n2i398msaf2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/indexing/test_scalar.py . [ 56%]
......                                                                   [ 56%]
../../nix/store/ky7ygianva07b30vg7vp4n2i398msaf2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/indexing/test_timedelta.py . [ 56%]
building of '/nix/store/r3z8101j41yiia5b6iaddapips5h4l1h-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dx0r3fqkqlk4755cckrfvlp232mwp7cj-python2.7-pymc3-3.2.drv': 2 dependencies couldn't be built
building of '/nix/store/xkvpfql5vfpyfijz4vsr1yccw7k2wnwv-python3.6-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fhd7hsh98fpbrzj71306pwdp2f5a4pyh-python3.6-pymc3-3.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dx0r3fqkqlk4755cckrfvlp232mwp7cj-python2.7-pymc3-3.2.drv', '/nix/store/fhd7hsh98fpbrzj71306pwdp2f5a4pyh-python3.6-pymc3-3.2.drv' failed
```
