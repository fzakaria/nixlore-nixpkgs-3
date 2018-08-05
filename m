From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: 3.9.0 -> 3.10.0
Date: Sun, 05 Aug 2018 14:24:06 +0000
Message-ID: <44484.c410523590@nixpkgs.nixlore.dev>
In-Reply-To: <44484@nixpkgs.nixlore.dev>
References: <44484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44484#issuecomment-410523590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44484&attempt_id=582d884d-a8b4-4d86-bdb0-d2a2c56d4755)

Attempted: openshift

Partial log (click to expand)
```
warning: GOPATH set to GOROOT (/nix/store/cnbbnl551bja8nrwzb5avfgpdpmyp5ah-go-1.9.5/share/go) has no effect
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0
shrinking /nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0/bin/openshift
shrinking /nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0/bin/oc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0/bin
patching script interpreter paths in /nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0
checking for references to /build in /nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0...
/nix/store/mw34rvbjqgdm6rq3y0bw5m0d1j504q0k-openshift-origin-3.10.0
```
