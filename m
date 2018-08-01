From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent: init at 4.1.1-2.11
Date: Wed, 01 Aug 2018 19:34:30 +0000
Message-ID: <43137.c409695217@nixpkgs.nixlore.dev>
In-Reply-To: <43137@nixpkgs.nixlore.dev>
References: <43137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43137#issuecomment-409695217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43137&attempt_id=7bf8c8aa-c512-47a2-aec8-b743f2537d57)

Attempted: confluent

Partial log (click to expand)
```
/nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11/bin/support-metrics-bundle: interpreter directive changed from "/bin/bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11/bin/zookeeper-security-migration: interpreter directive changed from "/bin/bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11/bin/zookeeper-server-start: interpreter directive changed from "/bin/bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11/bin/zookeeper-server-stop: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11/bin/zookeeper-shell: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11/bin
patching script interpreter paths in /nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11
/nix/store/7a8d4j97mg8k3r28v7bfnylfmvn45xq7-confluent-4.1.1-2.11
```
