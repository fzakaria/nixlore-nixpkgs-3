From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.confluent-kafka: fix build
Date: Sat, 08 Sep 2018 19:31:15 +0000
Message-ID: <46380.c419667422@nixpkgs.nixlore.dev>
In-Reply-To: <46380@nixpkgs.nixlore.dev>
References: <46380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46380#issuecomment-419667422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46380&attempt_id=0326840e-cb3b-4607-9a9d-774786174926)

Attempted: python27Packages.confluent-kafka, python36Packages.confluent-kafka

Partial log (click to expand)
```
writing manifest file 'confluent_kafka.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-2.7/confluent_kafka/cimpl.so -> confluent_kafka

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/47gmf1q23y6f71jyw4xgr1fc1ap0x00d-python2.7-confluent-kafka-0.11.5
/nix/store/fndpms06zxvhk4q9gwx12x8a97splcis-python3.6-confluent-kafka-0.11.5
```
