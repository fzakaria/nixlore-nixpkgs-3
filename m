From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.circus: fix build, add meta
Date: Thu, 20 Sep 2018 22:17:20 +0000
Message-ID: <47066.c423352216@nixpkgs.nixlore.dev>
In-Reply-To: <47066@nixpkgs.nixlore.dev>
References: <47066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47066#issuecomment-423352216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47066&attempt_id=383a0055-fc5e-4041-83b8-8a64647dc5fd)

Attempted: python27Packages.circus, python36Packages.circus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/lib  /nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/bin
patching script interpreter paths in /nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0
checking for references to /build in /nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0...
wrapping `/nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/bin/circus-plugin'...
wrapping `/nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/bin/circus-top'...
wrapping `/nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/bin/circusctl'...
wrapping `/nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/bin/circusd-stats'...
wrapping `/nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0/bin/circusd'...
/nix/store/kffmgr9bvawz509f7x1dphxy42adv876-python2.7-circus-0.15.0
/nix/store/1nyfsjr2da276a0f8dzqwpwlhm2k8c18-python3.6-circus-0.15.0
```
