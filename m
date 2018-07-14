From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 14:15:17 +0000
Message-ID: <42807.c405026306@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405026306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=9d0b7c92-a9de-458c-9f4b-4909e9fabd76)

Attempted: python3.pkgs.onnx

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.onnx

Partial log (click to expand)
```
    self.distribution.run_command(command)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "setup.py", line 196, in run
    subprocess.check_call(build_args)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/subprocess.py", line 291, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/mljc13j342vgznm1wcdpp23pbhv4nnbm-cmake-3.11.2/bin/cmake', '--build', '.', '--', '-j', '4']' returned non-zero exit status 2.
builder for '/nix/store/9d8jy2aqxp5bnwfxvay5chb499vvi5q0-python3.6-onnx-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/9d8jy2aqxp5bnwfxvay5chb499vvi5q0-python3.6-onnx-1.2.2.drv' failed
```
