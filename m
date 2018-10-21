From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coturn: 4.5.0.7 -> 4.5.0.8
Date: Sun, 21 Oct 2018 20:41:30 +0000
Message-ID: <48525.c431702247@nixpkgs.nixlore.dev>
In-Reply-To: <48525@nixpkgs.nixlore.dev>
References: <48525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48525#issuecomment-431702247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48525&attempt_id=9df7e2ec-5163-4cb2-a855-cc5f713aee3f)

Attempted: coturn

Partial log (click to expand)
```
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_sctp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_tls_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_relay_cert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_dtls_client_cert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_tls_client_cert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_dtls_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/examples/turnserver/scripts/longtermsecure/secure_tls_client_c2c_tcp_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8/share/doc/turnserver/schema.mongo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8...
/nix/store/iq2hvwswc0hcj8z85j1xr4xk048c716s-coturn-4.5.0.8
```
