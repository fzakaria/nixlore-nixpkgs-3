From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-cpuinfo: Fix darwin build
Date: Sun, 30 Sep 2018 19:18:07 +0000
Message-ID: <47558.c425744371@nixpkgs.nixlore.dev>
In-Reply-To: <47558@nixpkgs.nixlore.dev>
References: <47558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47558#issuecomment-425744371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47558&attempt_id=568dadc8-6892-4726-871e-e0993c5c365e)

Attempted: python27Packages.py-cpuinfo, python36Packages.py-cpuinfo

Partial log (click to expand)
```
tests/test_parse_cpu_string.py ...                                       [ 91%]
tests/test_parse_errors.py ..                                            [ 92%]
tests/test_pcbsd_10_x86_64.py ...                                        [ 94%]
tests/test_solaris_11_x86_32.py ...                                      [ 95%]
tests/test_windows_10_x86_64.py ....                                     [ 97%]
tests/test_windows_8_x86_64.py ....                                      [100%]

============= 196 passed, 2 skipped, 2 deselected in 0.67 seconds ==============
/nix/store/ws2q7r50sscqwh2fq74p36icijfx9x4y-python2.7-py-cpuinfo-4.0.0
/nix/store/5nmy9krfiqy5dj0s8ar4pc6m0ddb77sb-python3.6-py-cpuinfo-4.0.0
```
