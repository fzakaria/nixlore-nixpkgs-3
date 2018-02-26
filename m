From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.5.0.6 -> 4.5.0.7
Date: Mon, 26 Feb 2018 02:03:45 +0000
Message-ID: <35597.c368369406@nixpkgs.nixlore.dev>
In-Reply-To: <35597@nixpkgs.nixlore.dev>
References: <35597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35597#issuecomment-368369406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35597&attempt_id=fb928fdd-ffdc-43e5-9220-4628bd623629)

Partial log (click to expand)
```
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_udp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_sctp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_tls_client_c2c_tcp_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_dos_attack.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_dtls_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/longtermsecure/secure_tls_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/selfloadbalance/secure_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/examples/turnserver/scripts/selfloadbalance/secure_dos_attack.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7/share/doc/turnserver/schema.mongo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85gkzm92dsfa12hxj2yh3ik3iqny13ss-coturn-4.5.0.7
```
