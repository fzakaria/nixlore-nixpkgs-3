From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite-agent: 2.1.13 -> 2.6.9
Date: Fri, 16 Feb 2018 17:38:12 +0000
Message-ID: <35034.c366305311@nixpkgs.nixlore.dev>
In-Reply-To: <35034@nixpkgs.nixlore.dev>
References: <35034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35034#issuecomment-366305311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35034&attempt_id=c4c01ab1-18e7-46e5-808f-9ab737a4a909)

Partial log (click to expand)
```
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/command.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-artifact.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-exit.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/post-artifact.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/pre-checkout.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
/nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/packaging/linux/root/usr/share/buildkite-agent/hooks/environment.sample: interpreter directive changed from "/bin/bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-buildkite-agent-2.6.9.drv-0 in /nix/store/vzbs0in1zvqkg3pm8vslf9ggvrg2zjg9-buildkite-agent-2.6.9...
/nix/store/b44063nfmyjj6yx8nl4zy0xqj5pgsq1k-buildkite-agent-2.6.9-bin
```
