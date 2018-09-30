From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-cpuinfo: Fix darwin build
Date: Sun, 30 Sep 2018 19:17:28 +0000
Message-ID: <47558.c425744332@nixpkgs.nixlore.dev>
In-Reply-To: <47558@nixpkgs.nixlore.dev>
References: <47558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47558#issuecomment-425744332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47558&attempt_id=55f350ff-1657-4dd7-b819-9ad23c063eac)

Attempted: python27Packages.py-cpuinfo, python36Packages.py-cpuinfo

Partial log (click to expand)
```
tests/test_parse_cpu_string.py ...                                       [ 91%]
tests/test_parse_errors.py ..                                            [ 92%]
tests/test_pcbsd_10_x86_64.py ...                                        [ 94%]
tests/test_solaris_11_x86_32.py ...                                      [ 95%]
tests/test_windows_10_x86_64.py ....                                     [ 97%]
tests/test_windows_8_x86_64.py ....                                      [100%]

============= 196 passed, 2 skipped, 2 deselected in 1.33 seconds ==============
/nix/store/l72pwkamqp6zqa00i7px1wvfdqdwk7nl-python2.7-py-cpuinfo-4.0.0
/nix/store/297jw93i5b8jwzxwpl70gcws5s3lvjmc-python3.6-py-cpuinfo-4.0.0
```
