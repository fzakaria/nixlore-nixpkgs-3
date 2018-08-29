From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.3
Date: Wed, 29 Aug 2018 13:10:13 +0000
Message-ID: <45746.c416946727@nixpkgs.nixlore.dev>
In-Reply-To: <45746@nixpkgs.nixlore.dev>
References: <45746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45746#issuecomment-416946727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45746&attempt_id=dfe433c4-4077-43f6-a346-b6eb02a5c3f6)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/publish/publish_both.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/rpm/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/rpm/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/rpm/control/posttrans: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/mac/bin/grafana: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/deb/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
/nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3/share/go/src/github.com/grafana/grafana/packaging/deb/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/qj97hq519h2r8am23x0v67qqcz9x6a6s-grafana-5.2.3...
/nix/store/13ny62s3qs16a724rqh26z2x8nj26wdv-grafana-5.2.3-bin
```
