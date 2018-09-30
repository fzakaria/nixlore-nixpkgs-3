From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-cpuinfo: Fix darwin build
Date: Sun, 30 Sep 2018 19:17:59 +0000
Message-ID: <47558.c425744366@nixpkgs.nixlore.dev>
In-Reply-To: <47558@nixpkgs.nixlore.dev>
References: <47558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47558#issuecomment-425744366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47558&attempt_id=36fb8138-88ea-4271-8b18-d2466540fa93)

Attempted: python27Packages.py-cpuinfo, python36Packages.py-cpuinfo

Partial log (click to expand)
```
tests/test_parse_cpu_string.py ...                                       [ 91%]
tests/test_parse_errors.py ..                                            [ 92%]
tests/test_pcbsd_10_x86_64.py ...                                        [ 94%]
tests/test_solaris_11_x86_32.py ...                                      [ 95%]
tests/test_windows_10_x86_64.py ....                                     [ 97%]
tests/test_windows_8_x86_64.py ....                                      [100%]

============= 196 passed, 2 skipped, 2 deselected in 0.91 seconds ==============
/nix/store/8sqf92zrzldyk363i71ym5x31gvxkgmj-python2.7-py-cpuinfo-4.0.0
/nix/store/vlq3wabzlp8xr0w56pi5xc73bh768rwm-python3.6-py-cpuinfo-4.0.0
```
