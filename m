From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 1.4.0 -> 1.4.2
Date: Wed, 27 May 2020 21:34:01 +0000
Message-ID: <88216.r419625455@nixpkgs.nixlore.dev>
In-Reply-To: <88216@nixpkgs.nixlore.dev>
References: <88216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88216#pullrequestreview-419625455
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88216
2 packages failed to build:
python37Packages.streamz python38Packages.streamz

17 packages built:
clickhouse collectd collectd-data haskellPackages.haskakafka haskellPackages.hw-kafka-client haskellPackages.hw-kafka-conduit haskellPackages.pipes-kafka kafkacat php72Extensions.rdkafka php73Extensions.rdkafka phpExtensions.rdkafka python27Packages.confluent-kafka python37Packages.confluent-kafka python38Packages.confluent-kafka rdkafka rsyslog vector
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
