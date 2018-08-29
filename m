From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.3
Date: Wed, 29 Aug 2018 13:10:42 +0000
Message-ID: <45746.c416946863@nixpkgs.nixlore.dev>
In-Reply-To: <45746@nixpkgs.nixlore.dev>
References: <45746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45746#issuecomment-416946863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45746&attempt_id=feee31e9-b7e1-46fd-99a6-5f114b90e0bf)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/deb/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/mac/bin/grafana: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/publish/publish_both.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/publish/publish_testing.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/rpm/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/rpm/control/posttrans: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/rpm/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/g6vaq4w0piz747pxg8mzyma0l02ywp3w-grafana-5.2.3...
/nix/store/zwk2f4bfyz81vzpq4909w63gr41zinsz-grafana-5.2.3-bin
```
