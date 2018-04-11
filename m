From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.30 -> 2.1.32
Date: Wed, 11 Apr 2018 09:53:22 +0000
Message-ID: <38746.c380395405@nixpkgs.nixlore.dev>
In-Reply-To: <38746@nixpkgs.nixlore.dev>
References: <38746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38746#issuecomment-380395405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38746&attempt_id=c72b413b-7696-461d-b308-02b71b2cb090)

Attempted: burp

Partial log (click to expand)
```
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/bin  /nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/sbin
patching script interpreter paths in /nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32
/nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
moving /nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/sbin/* to /nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32/bin
/nix/store/hkzl0b5spvb400j49qvidxzsvhfhdbfj-burp-2.1.32
```
