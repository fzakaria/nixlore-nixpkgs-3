From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: darwin/linux fix dlopen("libjansson.so.4")
Date: Sun, 19 Aug 2018 09:14:39 +0000
Message-ID: <45324.c414114577@nixpkgs.nixlore.dev>
In-Reply-To: <45324@nixpkgs.nixlore.dev>
References: <45324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45324#issuecomment-414114577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45324&attempt_id=4ef41f28-572a-4d81-9a2d-40bdcfd4d156)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0...
moving /nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/sbin/* to /nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0/bin
/nix/store/jcr9jlp7bxzmpvlmb3zf2wz7lcgvyb44-libvirt-4.6.0
```
