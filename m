From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4 -> 2.4.2
Date: Wed, 14 Mar 2018 09:15:52 +0000
Message-ID: <36845.c372953207@nixpkgs.nixlore.dev>
In-Reply-To: <36845@nixpkgs.nixlore.dev>
References: <36845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36845#issuecomment-372953207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36845&attempt_id=288735ef-c316-464e-b4c0-567e383db844)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/handlers/archive-cpio.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/handlers/image-http.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/handlers/archive-tar.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/helpers/image.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/helpers/apps/list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/helpers/help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/helpers/check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/libexec/singularity/helpers/inspect.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jrcqiqxr9ballrcyn9xizx2ahxraypl1-singularity-2.4.2/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
```
