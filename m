From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.circus: fix build, add meta
Date: Thu, 20 Sep 2018 22:16:56 +0000
Message-ID: <47066.c423352128@nixpkgs.nixlore.dev>
In-Reply-To: <47066@nixpkgs.nixlore.dev>
References: <47066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47066#issuecomment-423352128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47066&attempt_id=a2cb404d-1a35-440d-8c8a-7043ed71eb13)

Attempted: python27Packages.circus, python36Packages.circus

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/lib  /nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/bin
patching script interpreter paths in /nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0
checking for references to /build in /nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0...
wrapping `/nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/bin/circusd'...
wrapping `/nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/bin/circus-plugin'...
wrapping `/nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/bin/circusd-stats'...
wrapping `/nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/bin/circusctl'...
wrapping `/nix/store/dp63zpn70k4wm06dicxvw51d6vxvzkq3-python3.6-circus-0.15.0/bin/circus-top'...
```
