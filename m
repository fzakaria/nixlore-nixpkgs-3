From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 20 Mar 2018 17:12:06 +0000
Message-ID: <36978.c374680289@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-374680289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=8b358eb1-eec1-4535-8d81-b5131f797e3e)

Attempted: selinux-sandbox

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/bin  /nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/sbin
patching script interpreter paths in /nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7
/nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/share/sandbox/start: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/143hazf8s5236kvprxlrgw9fdgzkrg0v-python3-3.6.4/bin/python -Es"
/nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/share/sandbox/sandboxX.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/bin/sandbox: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/143hazf8s5236kvprxlrgw9fdgzkrg0v-python3-3.6.4/bin/python -Es"
checking for references to /build in /nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7...
moving /nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/sbin/* to /nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/bin
wrapping `/nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7/bin/sandbox'...
/nix/store/dy8vlsl18x439sbydss4bw0718gfdc7n-selinux-sandbox-2.7
```
