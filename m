From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update providers
Date: Fri, 03 Aug 2018 23:16:45 +0000
Message-ID: <44430.c410399209@nixpkgs.nixlore.dev>
In-Reply-To: <44430@nixpkgs.nixlore.dev>
References: <44430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44430#issuecomment-410399209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44430&attempt_id=fc574047-4356-4cd0-9801-79bdb48e8305)

Attempted: terraform, terraform-provider-libvirt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin
shrinking /nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin/bin/terraform-provider-libvirt
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin/bin
patching script interpreter paths in /nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin
checking for references to /build in /nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/mvbwmqrqbzrmqd129jn0c3zdj6r1kykp-terraform-0.11.7-bin
/nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin
```
