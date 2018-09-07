From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 07 Sep 2018 07:45:01 +0000
Message-ID: <46298.c419353045@nixpkgs.nixlore.dev>
In-Reply-To: <46298@nixpkgs.nixlore.dev>
References: <46298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46298#issuecomment-419353045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46298&attempt_id=f219e50a-1f74-4cb6-848a-9146aefd5f20)

Attempted: burp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/share/burp/scripts/backup_tool_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4...
moving /nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/sbin/* to /nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4/bin
/nix/store/5r49xnq8ybx50sdqsmfxx2399v3k5m3q-burp-2.2.4
```
