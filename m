From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paxctl: Fix darwin and cross and use for linux cross for 18.09
Date: Wed, 26 Sep 2018 20:48:43 +0000
Message-ID: <47399.c424864693@nixpkgs.nixlore.dev>
In-Reply-To: <47399@nixpkgs.nixlore.dev>
References: <47399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47399#issuecomment-424864693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47399&attempt_id=72b01b69-a2f9-4018-8478-7d44deb0ad80)

Attempted: paxctl

Partial log (click to expand)
```
install -D  --mode a=rx paxctl /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/sbin/paxctl
install -D  --mode a=r paxctl.1 /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/share/man/man1/paxctl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9
shrinking /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/sbin/paxctl
gzipping man pages under /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/share/man/
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/sbin
checking for references to /build in /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9...
moving /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/sbin/* to /nix/store/x0bzzc75l46ijrm9dgv6xjdi53x1ksxx-paxctl-0.9/bin
```
