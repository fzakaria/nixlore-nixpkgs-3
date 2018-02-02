From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Fri, 02 Feb 2018 20:50:03 +0000
Message-ID: <34532.c362703326@nixpkgs.nixlore.dev>
In-Reply-To: <34532@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-362703326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34532&attempt_id=none)

Partial log (click to expand)
```
    self.run_command(cmd)
  File "/nix/store/53dyjh7xjhnbibqllr7j27lk2h98n7j7-python3-3.6.4/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/514aqfsmhlmf4lw4vg6k2sj1dgh3zd62-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/command/test.py", line 226, in run
    self.run_tests()
  File "/nix/store/514aqfsmhlmf4lw4vg6k2sj1dgh3zd62-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/command/test.py", line 233, in run_tests
    module = self.test_suite.split('.')[0]
AttributeError: 'NoneType' object has no attribute 'split'
builder for ‘/nix/store/xiavzdlf0fj7jafhglyn5l29s5zrsvfg-python3.6-pysam-0.13.drv’ failed with exit code 1
error: build of ‘/nix/store/xiavzdlf0fj7jafhglyn5l29s5zrsvfg-python3.6-pysam-0.13.drv’ failed
```
