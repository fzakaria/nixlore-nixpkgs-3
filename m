From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coturn: 4.5.0.7 -> 4.5.0.8
Date: Tue, 16 Oct 2018 06:41:18 +0000
Message-ID: <48525.c430119253@nixpkgs.nixlore.dev>
In-Reply-To: <48525@nixpkgs.nixlore.dev>
References: <48525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48525#issuecomment-430119253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48525&attempt_id=019cc892-a6e3-4d0d-ac5c-804f33554802)

Attempted: coturn

Partial log (click to expand)
```
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecuredb/secure_relay_with_db_sqlite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecuredb/secure_relay_with_db_mysql_ssl.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/peer.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/mobile/mobile_tls_client_c2c_tcp_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/mobile/mobile_dtls_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/mobile/mobile_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/mobile/mobile_tcp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8/share/examples/turnserver/scripts/mobile/mobile_udp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8...
/nix/store/01mqnrhl3ys8pzms747r00d2rm36rykq-coturn-4.5.0.8
```
