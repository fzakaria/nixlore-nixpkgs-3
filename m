From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coturn: 4.5.0.7 -> 4.5.0.8
Date: Tue, 16 Oct 2018 06:40:42 +0000
Message-ID: <48525.c430119122@nixpkgs.nixlore.dev>
In-Reply-To: <48525@nixpkgs.nixlore.dev>
References: <48525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48525#issuecomment-430119122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48525&attempt_id=8d6f8e85-239f-4069-8222-bb687a0aee2c)

Attempted: coturn

Partial log (click to expand)
```
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/loadbalance/slave_relay_1.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/loadbalance/master_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/basic/udp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/basic/udp_c2c_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/basic/tcp_client_c2c_tcp_relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/basic/tcp_client.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/basic/relay.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8/share/examples/turnserver/scripts/basic/dos_attack.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8...
/nix/store/iqx3qnymww3a9rbxc13r9jfacq6zpmgv-coturn-4.5.0.8
```
