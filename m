From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 3.10 -> 3.11
Date: Mon, 12 Nov 2018 23:43:50 +0000
Message-ID: <49613.c438072633@nixpkgs.nixlore.dev>
In-Reply-To: <49613@nixpkgs.nixlore.dev>
References: <49613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49613#issuecomment-438072633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49613&attempt_id=667d6a24-8d8e-4b5f-b794-6c113579184c)

Attempted: openshift

Partial log (click to expand)
```
warning: GOPATH set to GOROOT (/nix/store/2jz7z8f6xnx1cv8vr6fmf21y96fg86ri-go-1.11/share/go) has no effect
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0
shrinking /nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0/bin/oc
shrinking /nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0/bin/openshift
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0/bin
patching script interpreter paths in /nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0
checking for references to /build in /nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0...
/nix/store/v6gm2lbfqm2xd58wf1x5fx10p2c15nd7-openshift-origin-3.11.0
```
