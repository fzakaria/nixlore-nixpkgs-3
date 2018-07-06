From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.1 -> 1.10.2
Date: Fri, 06 Jul 2018 18:30:46 +0000
Message-ID: <42961.c403113326@nixpkgs.nixlore.dev>
In-Reply-To: <42961@nixpkgs.nixlore.dev>
References: <42961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42961#issuecomment-403113326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42961&attempt_id=9491df48-87eb-42da-b3d8-324dc3e77439)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/qz4z4wbicdgwbpp6419m7yn4cc4wi0vj-syslog-ng-3.16.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qz4z4wbicdgwbpp6419m7yn4cc4wi0vj-syslog-ng-3.16.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qz4z4wbicdgwbpp6419m7yn4cc4wi0vj-syslog-ng-3.16.1...
moving /nix/store/qz4z4wbicdgwbpp6419m7yn4cc4wi0vj-syslog-ng-3.16.1/sbin/* to /nix/store/qz4z4wbicdgwbpp6419m7yn4cc4wi0vj-syslog-ng-3.16.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/rllfc454qypcqkqix1rsp6rprmx8qhwv-syslog-ng-3.16.1-man
gzipping man pages under /nix/store/rllfc454qypcqkqix1rsp6rprmx8qhwv-syslog-ng-3.16.1-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rllfc454qypcqkqix1rsp6rprmx8qhwv-syslog-ng-3.16.1-man
checking for references to /build in /nix/store/rllfc454qypcqkqix1rsp6rprmx8qhwv-syslog-ng-3.16.1-man...
/nix/store/qz4z4wbicdgwbpp6419m7yn4cc4wi0vj-syslog-ng-3.16.1
```
