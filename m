From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: init at 1.13.0
Date: Tue, 15 May 2018 07:31:24 +0000
Message-ID: <40527.c389071462@nixpkgs.nixlore.dev>
In-Reply-To: <40527@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527#issuecomment-389071462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40527&attempt_id=7cefc6bb-e6a4-4fcd-8a24-df0dffc7e59e)

Attempted: python3.pkgs.asyncssh

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.asyncssh

Partial log (click to expand)
```







error: Test failed: <unittest.runner.TextTestResult run=845 errors=1 failures=0>
builder for '/nix/store/xq13ylrk7kpnwqb9cwly38j94y3k3wxf-python3.6-asyncssh-1.12.2.drv' failed with exit code 1
error: build of '/nix/store/xq13ylrk7kpnwqb9cwly38j94y3k3wxf-python3.6-asyncssh-1.12.2.drv' failed
```
