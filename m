From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: 1.5.1 -> 2.0.0
Date: Wed, 07 Nov 2018 21:35:28 +0000
Message-ID: <49886.c436785708@nixpkgs.nixlore.dev>
In-Reply-To: <49886@nixpkgs.nixlore.dev>
References: <49886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49886#issuecomment-436785708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49886&attempt_id=89a8a096-9a2a-45ce-843b-70d39b63c4f6)

Attempted: virtmanager

Partial log (click to expand)
```
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/share/virt-manager/virt-install: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/share/virt-manager/virt-manager: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/share/virt-manager/virt-xml: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/bin/.virt-xml-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/bin/.virt-manager-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/bin/.virt-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/bin/.virt-convert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0/bin/.virt-clone-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0...
/nix/store/d7a68103pri7447bhyvfd131dc5jl0fr-virt-manager-2.0.0
```
