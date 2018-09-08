From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.confluent-kafka: fix build
Date: Sat, 08 Sep 2018 19:31:03 +0000
Message-ID: <46380.c419667398@nixpkgs.nixlore.dev>
In-Reply-To: <46380@nixpkgs.nixlore.dev>
References: <46380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46380#issuecomment-419667398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46380&attempt_id=9f42bc45-8dfd-40db-be67-8c58d3811c7b)

Attempted: python27Packages.confluent-kafka, python36Packages.confluent-kafka

Partial log (click to expand)
```
writing manifest file 'confluent_kafka.egg-info/SOURCES.txt'
running build_ext
copying build/lib.macosx-10.10-x86_64-2.7/confluent_kafka/cimpl.so -> confluent_kafka

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/wv3jdx7lalb18kyl4vqf4jypyh5rkwdl-python2.7-confluent-kafka-0.11.5
/nix/store/98c0bj73924zcxi2qm67vrz7yxxj2la4-python3.6-confluent-kafka-0.11.5
```
