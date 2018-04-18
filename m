From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Wed, 18 Apr 2018 20:08:24 +0000
Message-ID: <39121.c382512914@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-382512914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39121&attempt_id=ebbea2da-b8c7-4cb9-aea0-428f92ed0d2c)

Attempted: passExtensions.import, passExtensions.otp, passExtensions.tomb, passExtensions.update

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1/lib
patching script interpreter paths in /nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1
/nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1/lib/password-store/extensions/close.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1/lib/password-store/extensions/open.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1/lib/password-store/extensions/tomb.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1...
/nix/store/gyy8qh1184wbm6jz1kynv0r236aj54ks-pass-import-2.2
/nix/store/1y8x4f9wzmgj69mkj7mmcs3r8bcxd0bk-pass-otp-1.1.0
/nix/store/bv8basiz9finrg4hjvz4hlvrvbbxjkzx-pass-tomb-1.1
/nix/store/mv7kp05ngy8wm4f9apy27vip59cwdj0q-pass-update-2.0
```
