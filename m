From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 3.0.1 -> 3.0.2
Date: Fri, 24 Aug 2018 09:45:10 +0000
Message-ID: <45563.c415709703@nixpkgs.nixlore.dev>
In-Reply-To: <45563@nixpkgs.nixlore.dev>
References: <45563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45563#issuecomment-415709703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45563&attempt_id=8d171d2d-d61a-4ff1-9262-a3626e3d498e)

Attempted: lxc

Partial log (click to expand)
```
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/hooks/ubuntu-cloud-prep: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/hooks/clonehostname: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/hooks/dhclient: interpreter directive changed from " /bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/hooks/nvidia: interpreter directive changed from " /bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/templates/lxc-download: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/templates/lxc-busybox: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/templates/lxc-local: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/share/lxc/templates/lxc-oci: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2...
moving /nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/sbin/* to /nix/store/9mxpcrahqibykk81micbwbqcii3p9gvz-lxc-3.0.2/bin
```
