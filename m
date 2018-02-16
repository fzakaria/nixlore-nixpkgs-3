From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: 2.5.2 -> 2.5.4
Date: Fri, 16 Feb 2018 04:39:31 +0000
Message-ID: <34994.c366142400@nixpkgs.nixlore.dev>
In-Reply-To: <34994@nixpkgs.nixlore.dev>
References: <34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34994#issuecomment-366142400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34994&attempt_id=33d88eb4-82a7-4906-8d07-16ee485470f1)

Partial log (click to expand)
```
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/share/openvswitch/scripts/ovs-bugtool-bfd-show: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/share/openvswitch/scripts/ovs-save: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/share/openvswitch/scripts/ovs-ctl: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/etc/bash_completion.d/ovs-appctl-bashcomp.bash: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/bin/ovn-docker-underlay-driver: interpreter directive changed from " /usr/bin/python" to "/nix/store/pavb70y5sdpdfgx885zps9rxvc6a3iz3-python-2.7.14/bin/python"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/bin/ovn-docker-overlay-driver: interpreter directive changed from " /usr/bin/python" to "/nix/store/pavb70y5sdpdfgx885zps9rxvc6a3iz3-python-2.7.14/bin/python"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/bin/ovs-pki: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4/bin/ovs-docker: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4...
/nix/store/8jh0qsz3x18ng5qljlph3kwg9hq04nwj-openvswitch-2.5.4
```
