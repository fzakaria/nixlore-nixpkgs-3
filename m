From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Fri, 09 Mar 2018 07:46:43 +0000
Message-ID: <36359.c371738282@nixpkgs.nixlore.dev>
In-Reply-To: <36359@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#issuecomment-371738282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36359&attempt_id=2866a186-1c7b-4179-ae2a-0b06fe14ba16)

Partial log (click to expand)
```
  Failing w/o Encoding-Hint in Steps File (case: python2)  ..........

Issue #606 -- Name option with special unicode chars    # issue.features/issue0606.feature
  Use special unicode chars in --name options  ........

85 features passed, 0 failed, 2 skipped
213 scenarios passed, 0 failed, 3 skipped
1079 steps passed, 0 failed, 24 skipped, 0 undefined
Took 2m31.101s
[31;1merror:[0m build of '/nix/store/vxl6yq830jxwxv658s00fgiz1p0w8mnn-papis-0.5.3.drv' failed
```
