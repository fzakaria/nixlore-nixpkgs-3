From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 21 Sep 2018 01:20:40 +0000
Message-ID: <47093.c423383616@nixpkgs.nixlore.dev>
In-Reply-To: <47093@nixpkgs.nixlore.dev>
References: <47093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47093#issuecomment-423383616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47093&attempt_id=97dac8e0-5622-4340-9c7a-060777d8b5c5)

Attempted: burp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/bin  /nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/sbin
patching script interpreter paths in /nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/share/burp/scripts/backup_tool_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
moving /nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/sbin/* to /nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4/bin
/nix/store/p5209azm4xiih8560763m6cdbncgii3i-burp-2.2.4
```
