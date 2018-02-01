From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: enable building on darwin
Date: Thu, 01 Feb 2018 10:30:21 +0000
Message-ID: <34488.c362224438@nixpkgs.nixlore.dev>
In-Reply-To: <34488@nixpkgs.nixlore.dev>
References: <34488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34488#issuecomment-362224438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34488&attempt_id=none)

Partial log (click to expand)
```
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-command.sample: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-artifact.sample: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-command.sample: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-artifact.sample: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/lsb/buildkite-agent.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/docker-cleanup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-buildkite-agent-2.6.6.drv-0 in /nix/store/8y56qnbypa8v3ppidwl63gqirbczms4c-buildkite-agent-2.6.6...
/nix/store/1mqqws95vljx84jpwij89wl8m220jk9b-buildkite-agent-2.6.6-bin
```
