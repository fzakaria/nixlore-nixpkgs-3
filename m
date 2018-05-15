From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: init at 1.13.0
Date: Tue, 15 May 2018 07:38:32 +0000
Message-ID: <40527.c389073316@nixpkgs.nixlore.dev>
In-Reply-To: <40527@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527#issuecomment-389073316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40527&attempt_id=571a7b30-65aa-497a-9095-1913e94bdeb8)

Attempted: python3.pkgs.asyncssh

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.asyncssh

Partial log (click to expand)
```







error: Test failed: <unittest.runner.TextTestResult run=845 errors=1 failures=0>
builder for '/nix/store/4hp7gpjsx1z6xrl44mcw7yvxpkxz6wm7-python3.6-asyncssh-1.12.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/4hp7gpjsx1z6xrl44mcw7yvxpkxz6wm7-python3.6-asyncssh-1.12.2.drv' failed
```
