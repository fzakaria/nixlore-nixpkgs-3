From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: fix compatibility issue with iostat
Date: Thu, 31 May 2018 20:54:44 +0000
Message-ID: <41035.c393676732@nixpkgs.nixlore.dev>
In-Reply-To: <41035@nixpkgs.nixlore.dev>
References: <41035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41035#issuecomment-393676732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41035&attempt_id=f196f5f6-c475-4930-96a8-00463c0058bb)

Attempted: dd-agent

Partial log (click to expand)
```
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/dogstatsd.py: interpreter directive changed from "/opt/datadog-agent/embedded/bin/python" to "/nix/store/q3ncxyf9ql0wffblk758a2790mjfvan6-python-2.7.15/bin/python"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/packaging/datadog-agent/smartos/dd-agent: interpreter directive changed from "/bin/sh -x" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh -x"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/packaging/datadog-agent/source/agent: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/packaging/datadog-agent/source/install_agent.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/packaging/datadog-agent/source/setup_agent.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/packaging/debian/datadog-agent.init: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/packaging/osx/datadog-agent: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/agent/utils/pip-allow-failures.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2/bin/.dd-jmxfetch-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/xc6d6cy2nqlivnygxk7a53ai8chv8gxn-dd-agent-5.11.2
```
