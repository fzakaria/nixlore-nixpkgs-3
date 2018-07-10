From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent: init at 4.1.1-2.11
Date: Tue, 10 Jul 2018 10:52:27 +0000
Message-ID: <43137.c403782228@nixpkgs.nixlore.dev>
In-Reply-To: <43137@nixpkgs.nixlore.dev>
References: <43137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43137#issuecomment-403782228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43137&attempt_id=08c1851b-3748-4c90-a16b-24838eabb434)

Attempted: confluent

Partial log (click to expand)
```
/nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11/bin/confluent: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11/bin/ksql-server-stop: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11/bin/kafka-rest-start: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11/bin
patching script interpreter paths in /nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11
checking for references to /build in /nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11...
/nix/store/jz9pjc0rpdn4gn493b5hignw0cqwqimq-confluent-4.1.1-2.11
```
