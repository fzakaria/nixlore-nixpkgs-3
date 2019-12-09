From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 1.2.2 -> 1.3.0
Date: Mon, 09 Dec 2019 16:23:53 +0000
Message-ID: <75273.c563316894@nixpkgs.nixlore.dev>
In-Reply-To: <75273@nixpkgs.nixlore.dev>
References: <75273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75273#issuecomment-563316894
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
https://github.com/NixOS/nixpkgs/pull/75273
1 package failed to build:
python37Packages.streamz

13 package were built:
clickhouse collectd collectd-data haskellPackages.haskakafka haskellPackages.hw-kafka-client haskellPackages.hw-kafka-conduit haskellPackages.pipes-kafka kafkacat python27Packages.confluent-kafka python37Packages.confluent-kafka python38Packages.confluent-kafka rdkafka rsyslog
```

streamz was alreayd broken on master, and this is just a feature release, lgtm.
