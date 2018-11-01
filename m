From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 3.10 -> 3.11
Date: Thu, 01 Nov 2018 23:38:04 +0000
Message-ID: <49613.c435222602@nixpkgs.nixlore.dev>
In-Reply-To: <49613@nixpkgs.nixlore.dev>
References: <49613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49613#issuecomment-435222602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49613&attempt_id=d32ad0de-c86a-4c89-b867-dcbc0359e3e3)

Attempted: openshift

Partial log (click to expand)
```
warning: GOPATH set to GOROOT (/nix/store/zlav9p2jp91p7vrlv9rbqm1jjmkab5jz-go-1.10.3/share/go) has no effect
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0
shrinking /nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0/bin/oc
shrinking /nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0/bin/openshift
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0/bin
patching script interpreter paths in /nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0
checking for references to /build in /nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0...
/nix/store/4szszfcn27x2pai7z964pgy7sv5yfyqd-openshift-origin-3.11.0
```
