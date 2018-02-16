From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: 2.5.2 -> 2.5.4
Date: Fri, 16 Feb 2018 04:39:17 +0000
Message-ID: <34994.c366142379@nixpkgs.nixlore.dev>
In-Reply-To: <34994@nixpkgs.nixlore.dev>
References: <34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34994#issuecomment-366142379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34994&attempt_id=f6aad537-684a-4b0f-8c71-f2c8152c9a62)

Partial log (click to expand)
```
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-daemons-ver: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-ovs-ofctl-show: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-ovs-ofctl-dump-flows: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-ovs-appctl-dpif: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-bond-show: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-conntrack-dump: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovn-ctl: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4/share/openvswitch/scripts/ovs-monitor-ipsec: interpreter directive changed from " /usr/bin/env python" to "/nix/store/w81d7rbysi0rmf9c47njqbxjnllqv9cq-python-2.7.14/bin/python"
checking for references to /build in /nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4...
/nix/store/vb22cdx7cm20sczmwki2124f4f6djims-openvswitch-2.5.4
```
