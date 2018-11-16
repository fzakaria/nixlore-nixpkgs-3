From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hwdb fails to build during nixos-rebuild on 17.09 channel
Date: Fri, 16 Nov 2018 12:01:09 +0000
Message-ID: <35020.c439372820@nixpkgs.nixlore.dev>
In-Reply-To: <35020@nixpkgs.nixlore.dev>
References: <35020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35020#issuecomment-439372820
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same problem here using nixops to deploy my machine:

> rning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/systemd-udevd’
> patching /nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/tune2fs...
> patching /nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/udevadm...
> warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/udevadm’
> patching /nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/v4l_id...
> warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/v4l_id’
> testing patched programs...
> hello world
> /tmp/nix-build-extra-utils.drv-0/.attr-0: line 96: /nix/store/brxh74wgp086n7y89zznmd1ylkcnsxws-extra-utils/bin/udevadm: cannot execute binary file: Exec format error
