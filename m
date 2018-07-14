From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 14:38:20 +0000
Message-ID: <42807.c405027598@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405027598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=4447625b-3594-4815-bc10-fdd325ec733f)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx

Partial log (click to expand)
```
  File "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/lib/python2.7/distutils/dist.py", line 972, in run_command
    cmd_obj.run()
  File "setup.py", line 196, in run
    subprocess.check_call(build_args)
  File "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/lib/python2.7/subprocess.py", line 190, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '[u'/nix/store/mljc13j342vgznm1wcdpp23pbhv4nnbm-cmake-3.11.2/bin/cmake', u'--build', '.', u'--', u'-j', '4']' returned non-zero exit status 2
builder for '/nix/store/i5jhd39584ymkkfjhf6c7kgfpgwjzlfs-python3.6-onnx-1.2.2.drv' failed with exit code 1
builder for '/nix/store/4a0zcy6sqjyl80hhiljf4qbyvv17rv99-python2.7-onnx-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/4a0zcy6sqjyl80hhiljf4qbyvv17rv99-python2.7-onnx-1.2.2.drv', '/nix/store/i5jhd39584ymkkfjhf6c7kgfpgwjzlfs-python3.6-onnx-1.2.2.drv' failed
```
