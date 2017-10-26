From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 4.5.2 -> 4.6.0
Date: Thu, 26 Oct 2017 13:03:52 +0000
Message-ID: <30823.r72183331@nixpkgs.nixlore.dev>
In-Reply-To: <30823@nixpkgs.nixlore.dev>
References: <30823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30823#pullrequestreview-72183331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/mac/bin/grafana: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/deb/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/deb/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/sh"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/rpm/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/rpm/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/sh"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/rpm/control/posttrans: interpreter directive changed from "/bin/sh" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/sh"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/publish/publish_testing.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
/nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0/share/go/src/github.com/grafana/grafana/packaging/publish/publish_both.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-grafana-v4.6.0.drv-0 in /nix/store/rfpb3l5rfy0nyh76p514k0lldx8x8553-grafana-v4.6.0...
/nix/store/20y8km3n70i4ckg7b4iwylxkq2njgv2z-grafana-v4.6.0-bin
```
