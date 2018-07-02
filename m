From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow-tensorboard: 1.7.0 -> 1.9.0
Date: Mon, 02 Jul 2018 21:58:56 +0000
Message-ID: <42783.c401950714@nixpkgs.nixlore.dev>
In-Reply-To: <42783@nixpkgs.nixlore.dev>
References: <42783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42783#issuecomment-401950714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42783&attempt_id=6eab3992-2f21-4b13-9057-98addaed7922)

Attempted: python2.pkgs.tensorflow

Partial log (click to expand)
```
Requirement already satisfied: mock>=2.0.0 in /nix/store/bpqqimy6i2q4ps04mnqicvz7zccn34cd-python2.7-mock-2.0.0/lib/python2.7/site-packages (from tensorflow==1.7.1) (2.0.0)
Requirement already satisfied: enum34>=1.1.6 in /nix/store/ikzm75zqzjvzkfqjsgny638ga1zr8x3y-python2.7-enum34-1.1.6/lib/python2.7/site-packages (from tensorflow==1.7.1) (1.1.6)
Requirement already satisfied: gast>=0.2.0 in /nix/store/2yqp7byfs58qrz9z3cpyjljmi1wnfch6-python2.7-gast-0.2.0/lib/python2.7/site-packages (from tensorflow==1.7.1) (0.2.0)
Requirement already satisfied: termcolor>=1.1.0 in /nix/store/fswzglngx3ihaj2miwbq1zy2syvxjfxy-python2.7-termcolor-1.1.0/lib/python2.7/site-packages (from tensorflow==1.7.1) (1.1.0)
Requirement already satisfied: absl-py>=0.1.6 in /nix/store/5nn7gr22vyj6dz3cgzb87s1mz9wws7ss-python2.7-absl-py-0.2.2/lib/python2.7/site-packages (from tensorflow==1.7.1) (0.2.2)
Collecting tensorboard<1.8.0,>=1.7.0 (from tensorflow==1.7.1)
  Could not find a version that satisfies the requirement tensorboard<1.8.0,>=1.7.0 (from tensorflow==1.7.1) (from versions: )
No matching distribution found for tensorboard<1.8.0,>=1.7.0 (from tensorflow==1.7.1)
builder for '/nix/store/029fl74hflk6ikf5adflrs9vhh691qln-python2.7-tensorflow-1.7.1.drv' failed with exit code 1
error: build of '/nix/store/029fl74hflk6ikf5adflrs9vhh691qln-python2.7-tensorflow-1.7.1.drv' failed
```
