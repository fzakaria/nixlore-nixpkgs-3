From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.confluent-kafka: 0.11.5 -> 0.11.6
Date: Sun, 18 Nov 2018 22:43:44 +0000
Message-ID: <50635.c439732763@nixpkgs.nixlore.dev>
In-Reply-To: <50635@nixpkgs.nixlore.dev>
References: <50635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50635#issuecomment-439732763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50635&attempt_id=9af650d7-a4f8-4b78-83ce-8f9c7173027e)

Attempted: python36Packages.confluent-kafka

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-confluent-kafka-0.11.6.drv-0/confluent-kafka-0.11.6/dist /private/tmp/nix-build-python3.6-confluent-kafka-0.11.6.drv-0/confluent-kafka-0.11.6
Processing ./confluent_kafka-0.11.6-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: confluent-kafka
Successfully installed confluent-kafka-0.11.6
/private/tmp/nix-build-python3.6-confluent-kafka-0.11.6.drv-0/confluent-kafka-0.11.6
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xid26svhxlmnppirz63wrwrapn4rnshx-python3.6-confluent-kafka-0.11.6/lib
patching script interpreter paths in /nix/store/xid26svhxlmnppirz63wrwrapn4rnshx-python3.6-confluent-kafka-0.11.6
/nix/store/xid26svhxlmnppirz63wrwrapn4rnshx-python3.6-confluent-kafka-0.11.6
```
