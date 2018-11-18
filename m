From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.confluent-kafka: 0.11.5 -> 0.11.6
Date: Sun, 18 Nov 2018 22:43:12 +0000
Message-ID: <50635.c439732721@nixpkgs.nixlore.dev>
In-Reply-To: <50635@nixpkgs.nixlore.dev>
References: <50635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50635#issuecomment-439732721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50635&attempt_id=2075cf6f-236b-4a43-98e6-b92c1295906b)

Attempted: python36Packages.confluent-kafka

Partial log (click to expand)
```
Successfully installed confluent-kafka-0.11.6
/build/confluent-kafka-0.11.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x4zc9f94ynj5525y2v173l214cscp5vc-python3.6-confluent-kafka-0.11.6
shrinking /nix/store/x4zc9f94ynj5525y2v173l214cscp5vc-python3.6-confluent-kafka-0.11.6/lib/python3.6/site-packages/confluent_kafka/cimpl.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4zc9f94ynj5525y2v173l214cscp5vc-python3.6-confluent-kafka-0.11.6/lib
patching script interpreter paths in /nix/store/x4zc9f94ynj5525y2v173l214cscp5vc-python3.6-confluent-kafka-0.11.6
checking for references to /build in /nix/store/x4zc9f94ynj5525y2v173l214cscp5vc-python3.6-confluent-kafka-0.11.6...
/nix/store/x4zc9f94ynj5525y2v173l214cscp5vc-python3.6-confluent-kafka-0.11.6
```
