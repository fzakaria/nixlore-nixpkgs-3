From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Tue, 25 Sep 2018 08:52:14 +0000
Message-ID: <34265.c424259450@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-424259450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34265&attempt_id=5185ad3d-4cf4-4df4-8d1e-74af417d8dd6)

Attempted: rabbitmq-server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g30cvk3ay8hv56wxfmjk08hn7gzi6q2h-rabbitmq-server-3.7.8-man
gzipping man pages under /nix/store/g30cvk3ay8hv56wxfmjk08hn7gzi6q2h-rabbitmq-server-3.7.8-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g30cvk3ay8hv56wxfmjk08hn7gzi6q2h-rabbitmq-server-3.7.8-man
checking for references to /build in /nix/store/g30cvk3ay8hv56wxfmjk08hn7gzi6q2h-rabbitmq-server-3.7.8-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/76dc97my11vin2d7ymlbnl0s7j74s75s-rabbitmq-server-3.7.8-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/76dc97my11vin2d7ymlbnl0s7j74s75s-rabbitmq-server-3.7.8-doc
checking for references to /build in /nix/store/76dc97my11vin2d7ymlbnl0s7j74s75s-rabbitmq-server-3.7.8-doc...
/nix/store/v35gyq73wpkn8gi7v0lgb759hsskjvla-rabbitmq-server-3.7.8
```
