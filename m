From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.libvirt: fix plugin output
Date: Tue, 16 Oct 2018 16:46:00 +0000
Message-ID: <48577.c430310955@nixpkgs.nixlore.dev>
In-Reply-To: <48577@nixpkgs.nixlore.dev>
References: <48577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48577#issuecomment-430310955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48577&attempt_id=93304418-b65b-431d-9799-9044eeb79dc7)

Attempted: terraform-providers.libvirt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ki04h9vsqjshkl1rchrlz92mmy0kc7cn-terraform-provider-libvirt-0.4-bin
shrinking /nix/store/ki04h9vsqjshkl1rchrlz92mmy0kc7cn-terraform-provider-libvirt-0.4-bin/bin/terraform-provider-libvirt_v0.4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ki04h9vsqjshkl1rchrlz92mmy0kc7cn-terraform-provider-libvirt-0.4-bin/bin
patching script interpreter paths in /nix/store/ki04h9vsqjshkl1rchrlz92mmy0kc7cn-terraform-provider-libvirt-0.4-bin
checking for references to /build in /nix/store/ki04h9vsqjshkl1rchrlz92mmy0kc7cn-terraform-provider-libvirt-0.4-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/ki04h9vsqjshkl1rchrlz92mmy0kc7cn-terraform-provider-libvirt-0.4-bin
```
