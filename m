From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.sysdig: 0.22.1 -> 0.23.1
Date: Thu, 06 Sep 2018 18:22:35 +0000
Message-ID: <46177.c419193952@nixpkgs.nixlore.dev>
In-Reply-To: <46177@nixpkgs.nixlore.dev>
References: <46177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46177#issuecomment-419193952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46177&attempt_id=8f561a36-1802-4bb3-98e9-8a385f3e7c57)

Attempted: linuxPackages.sysdig

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1
shrinking /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1/bin/csysdig
shrinking /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1/bin/sysdig
gzipping man pages under /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1/lib  /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1/bin
patching script interpreter paths in /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1
/nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1/bin/sysdig-probe-loader: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1...
/nix/store/36a3qc65j0yqgxrr24qcc8nymw9y5mwm-sysdig-0.23.1
```
