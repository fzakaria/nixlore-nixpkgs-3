From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 21:50:27 +0000
Message-ID: <50781.c440054181@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440054181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=d66f3f7c-e92d-4285-a5e1-66f1c9f887f3)

Attempted: terraform, terraform_0_12, terragrunt

Partial log (click to expand)
```
/nix/store/r4sahv4pkqb5b0qm4gg6qik6nd2i34bf-libvirt-4.7.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/r4sahv4pkqb5b0qm4gg6qik6nd2i34bf-libvirt-4.7.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/r4sahv4pkqb5b0qm4gg6qik6nd2i34bf-libvirt-4.7.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r4sahv4pkqb5b0qm4gg6qik6nd2i34bf-libvirt-4.7.0...
moving /nix/store/r4sahv4pkqb5b0qm4gg6qik6nd2i34bf-libvirt-4.7.0/sbin/* to /nix/store/r4sahv4pkqb5b0qm4gg6qik6nd2i34bf-libvirt-4.7.0/bin
cannot build derivation '/nix/store/abq75g7fwggvrx6yn48hzaqy96w98fym-terraform-provider-libvirt-0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wlv9cxnymczik2sdhyh20h5nscmdfk4c-tf-plugin-env.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/dsk049wmm8ms2hk2bnwymyi0al1vrbzj-terraform-0.11.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dkz74jaa5nh5d8jakqmbb7kmax24q960-terragrunt-0.17.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dkz74jaa5nh5d8jakqmbb7kmax24q960-terragrunt-0.17.2.drv', '/nix/store/ih3f17hlgyflh05gp5nzqpj1zzzzd2sj-terraform-0.12.0-alpha2.drv' failed
```
