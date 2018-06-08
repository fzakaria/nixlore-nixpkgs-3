From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 08 Jun 2018 18:34:58 +0000
Message-ID: <41721.c395850307@nixpkgs.nixlore.dev>
In-Reply-To: <41721@nixpkgs.nixlore.dev>
References: <41721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41721#issuecomment-395850307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41721&attempt_id=9ce86f01-dcd0-448e-ad18-d3b9f8a9fb38)

Attempted: burp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/bin  /nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/sbin
patching script interpreter paths in /nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/share/burp/scripts/backup_tool_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
moving /nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/sbin/* to /nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4/bin
/nix/store/5xxnml59dmd7h9lhx2274j9vg65gjsab-burp-2.2.4
```
