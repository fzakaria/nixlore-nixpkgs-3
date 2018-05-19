From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: add {bash,zsh}-completion
Date: Sat, 19 May 2018 10:22:03 +0000
Message-ID: <40761.c390395415@nixpkgs.nixlore.dev>
In-Reply-To: <40761@nixpkgs.nixlore.dev>
References: <40761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40761#issuecomment-390395415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40761&attempt_id=a40ff7d7-0977-42ac-aefe-ac92868ef536)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0
shrinking /nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0/bin/openshift
shrinking /nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0/bin/oc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0
checking for references to /build in /nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0...
/nix/store/yb0qxrmg3k2dhjgr3bjbimnk020sms7p-openshift-origin-3.9.0
```
