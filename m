From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Fri, 04 May 2018 17:59:15 +0000
Message-ID: <39121.c386685460@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-386685460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39121&attempt_id=ada1d884-e4c9-4272-a283-5cbf8047fb7a)

Attempted: pass, pass-otp, passExtensions.pass-import, passExtensions.pass-otp, passExtensions.pass-tomb, passExtensions.pass-update

Partial log (click to expand)
```
/nix/store/5mkmwr0mq0vp5ix1qcqz1mn1qsrgrj5c-pass-tomb-1.1/lib/password-store/extensions/tomb.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5mkmwr0mq0vp5ix1qcqz1mn1qsrgrj5c-pass-tomb-1.1/lib/password-store/extensions/open.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5mkmwr0mq0vp5ix1qcqz1mn1qsrgrj5c-pass-tomb-1.1/lib/password-store/extensions/close.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5mkmwr0mq0vp5ix1qcqz1mn1qsrgrj5c-pass-tomb-1.1...
/nix/store/xmfzd9wszlcwmyh3wp79lwn42h6fc4nb-password-store-1.7.1
/nix/store/cs2256793azv60184ydxkczlwy4da1sn-password-store-1.7.1
/nix/store/f3jq07ypd133awrr43gc7kj4y5q0a0dz-pass-import-2.2
/nix/store/pbxyy18sab62q5wcalgg7r1rahns16is-pass-otp-1.1.0
/nix/store/5mkmwr0mq0vp5ix1qcqz1mn1qsrgrj5c-pass-tomb-1.1
/nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0
```
