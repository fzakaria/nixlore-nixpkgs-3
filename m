From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.cmd2: 0.8.0 -> 0.9.1
Date: Sat, 14 Jul 2018 19:48:25 +0000
Message-ID: <41934.c405045720@nixpkgs.nixlore.dev>
In-Reply-To: <41934@nixpkgs.nixlore.dev>
References: <41934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41934#issuecomment-405045720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41934&attempt_id=01952947-0d19-4b5d-9286-8194be501317)

Attempted: python36Packages.cmd2_9, python36Packages.cmd2_8, python27Packages.cmd2_8

Partial log (click to expand)
```
Installing collected packages: cmd2
Successfully installed cmd2-0.9.1
/private/tmp/nix-build-python3.6-cmd2-0.9.1.drv-0/cmd2-0.9.1
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/igf8qk59q7jnmy52rc4fgnw2z3brbrs9-python3.6-cmd2-0.9.1/lib
patching script interpreter paths in /nix/store/igf8qk59q7jnmy52rc4fgnw2z3brbrs9-python3.6-cmd2-0.9.1
/nix/store/igf8qk59q7jnmy52rc4fgnw2z3brbrs9-python3.6-cmd2-0.9.1
/nix/store/v406iap6hnmqq5x9shckvvd3xqgjsbiq-python3.6-cmd2-0.8.0
/nix/store/wp1rwm12day9nv6121fxzdqgymipnfp6-python2.7-cmd2-0.8.0
```
