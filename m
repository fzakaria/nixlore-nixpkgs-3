From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 2.6.9 -> 2.6.10
Date: Tue, 03 Apr 2018 14:41:23 +0000
Message-ID: <38322.c378274415@nixpkgs.nixlore.dev>
In-Reply-To: <38322@nixpkgs.nixlore.dev>
References: <38322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38322#issuecomment-378274415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38322&attempt_id=2e515944-b028-4b06-bbba-b8f11074cae4)

Attempted: buildkite-agent

Partial log (click to expand)
```
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-command.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-artifact.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-artifact.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-command.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-exit.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/docker-cleanup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qd074g3ynwkdpvpxy6hlzb4zxfk7hz9k-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/lsb/buildkite-agent.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/asvwznqxq03sn8cam8hrby0ya7ckjzlp-buildkite-agent-2.6.10-bin
```
