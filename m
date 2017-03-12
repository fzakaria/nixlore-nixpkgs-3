From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: switch to build from source & mostly fix on Darwin
Date: Sun, 12 Mar 2017 23:40:24 +0000
Message-ID: <23776.c285987668@nixpkgs.nixlore.dev>
In-Reply-To: <23776@nixpkgs.nixlore.dev>
References: <23776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23776#issuecomment-285987668
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this, there was a similar issue with fzf before.

```
github.com/dhiltgen/docker-machine-kvm/cmd/docker-machine-driver-kvm
installing
/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-docker-machine-kvm-0.8.2.drv-0/go /private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-docker-machine-kvm-0.8.2.drv-0
/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-docker-machine-kvm-0.8.2.drv-0
post-installation fixup
stripping (with flags -S) in /nix/store/csg7gahmydn6vmcaprsq5x01hgac8igv-docker-machine-kvm-0.8.2-bin/bin 
patching script interpreter paths in /nix/store/csg7gahmydn6vmcaprsq5x01hgac8igv-docker-machine-kvm-0.8.2-bin
patching script interpreter paths in /nix/store/sgdjl8ch9akjsz1wmdj7iz25hg9qa469-docker-machine-kvm-0.8.2
cycle detected in the references of ‘/nix/store/csg7gahmydn6vmcaprsq5x01hgac8igv-docker-machine-kvm-0.8.2-bin’
```
