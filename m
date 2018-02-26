From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.5.0.6 -> 4.5.0.7
Date: Mon, 26 Feb 2018 02:09:01 +0000
Message-ID: <35597.c368370107@nixpkgs.nixlore.dev>
In-Reply-To: <35597@nixpkgs.nixlore.dev>
References: <35597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35597#issuecomment-368370107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35597&attempt_id=47031c54-37ab-4355-986e-c58cb07a9982)

Partial log (click to expand)
```
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_tcp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_relay_secret_with_db_psql.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_relay_secret_with_db_mysql.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_relay_secret_with_db_redis.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_relay_secret.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_relay_secret_with_db_mongo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_relay_secret_with_db_sqlite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7/share/examples/turnserver/scripts/restapi/secure_udp_client_with_secret.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-coturn-4.5.0.7.drv-0 in /nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7...
/nix/store/70pa0xb505v9glp792ldfq66ifjbrk5i-coturn-4.5.0.7
```
