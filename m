From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 13:10:50 +0000
Message-ID: <38957.c381405465@nixpkgs.nixlore.dev>
In-Reply-To: <38957@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#issuecomment-381405465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38957&attempt_id=00a8745f-f947-41f2-b38f-b0ab67f7561d)

Attempted: python2.pkgs.pysensors, python3.pkgs.pysensors

Partial log (click to expand)
```
    import sensors
ImportError: Kernel interface error


----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
builder for '/nix/store/hqmq62pwy15w6bhbv1m8mqwlqavynn8a-python3.6-pysensors-2018-04-15.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/hqmq62pwy15w6bhbv1m8mqwlqavynn8a-python3.6-pysensors-2018-04-15.drv', '/nix/store/ysrjl96njqnbbw7d5wl0vqmzq6x18m6a-python2.7-pysensors-2018-04-15.drv' failed
```
