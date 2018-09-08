From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.confluent-kafka: fix build
Date: Sat, 08 Sep 2018 19:31:29 +0000
Message-ID: <46380.c419667429@nixpkgs.nixlore.dev>
In-Reply-To: <46380@nixpkgs.nixlore.dev>
References: <46380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46380#issuecomment-419667429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46380&attempt_id=895e6746-51e7-4ce0-9aea-69cb7ceff7dd)

Attempted: python27Packages.confluent-kafka, python36Packages.confluent-kafka

Partial log (click to expand)
```
writing manifest file 'confluent_kafka.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-2.7/confluent_kafka/cimpl.so -> confluent_kafka

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/hi2jqayqzv3zpiw64wzvs4kswpv6ppz0-python2.7-confluent-kafka-0.11.5
/nix/store/72ir40j9izinlr367q3f0vky1qsp6yw9-python3.6-confluent-kafka-0.11.5
```
