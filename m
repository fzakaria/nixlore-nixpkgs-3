From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kafka: 2.0.0 -> 2.0.1, Add 2.1
Date: Tue, 04 Dec 2018 17:32:08 +0000
Message-ID: <51463.rc238763500@nixpkgs.nixlore.dev>
In-Reply-To: <51463.rc238763291@nixpkgs.nixlore.dev>
References: <51463@nixpkgs.nixlore.dev> <51463.rc238763291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51463#discussion_r238763500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
> @@ -70,4 +70,6 @@ in with pkgs; {
>    kafka_0_11 = makeKafkaTest "kafka_0_11" apacheKafka_0_11;
>    kafka_1_0  = makeKafkaTest "kafka_1_0"  apacheKafka_1_0;
>    kafka_1_1  = makeKafkaTest "kafka_1_1"  apacheKafka_1_1;
> +  kafka_2_0  = makeKafkaTest "kafka_2_0"  apacheKafka_2_0;
> +  kafka_2_1  = makeKafkaTest "kafka_2_1"  apacheKafka_2_1;

And some version also could use an upgrade.
