From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Thu, 22 Feb 2018 14:07:42 +0000
Message-ID: <35151.c367691173@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-367691173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35151&attempt_id=c9a663e2-00de-4d2d-96b1-fbf169120f35)

Partial log (click to expand)
```
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/share/virt-manager/virt-install: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/share/virt-manager/virt-manager: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/share/virt-manager/virt-xml: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/bin/.virt-xml-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/bin/.virt-manager-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/bin/.virt-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/bin/.virt-convert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0/bin/.virt-clone-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0...
/nix/store/m32mh9dqn36i0zcyv3dlq7kwa56h8jkp-virt-manager-1.5.0
```
