From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 3.10 -> 3.11
Date: Mon, 12 Nov 2018 23:52:52 +0000
Message-ID: <49613.c438074962@nixpkgs.nixlore.dev>
In-Reply-To: <49613@nixpkgs.nixlore.dev>
References: <49613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49613#issuecomment-438074962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49613&attempt_id=e3c374a1-b7d9-455d-8a54-edb85fb7eff1)

Attempted: openshift

Partial log (click to expand)
```
warning: GOPATH set to GOROOT (/nix/store/g0qnlxjw2qs7rk0aamicy8z3x62pcrx8-go-1.11/share/go) has no effect
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0
shrinking /nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0/bin/openshift
shrinking /nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0/bin/oc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0/bin
patching script interpreter paths in /nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0
checking for references to /build in /nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0...
/nix/store/76cs1pk62pvqcd11w3v4qkygfnyrfs2d-openshift-origin-3.11.0
```
