From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Wed, 13 Jan 2021 10:31:25 +0000
Message-ID: <78430.c759358383@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759358383
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git grep vmw_balloon | cat
nixos/modules/profiles/all-hardware.nix:      "mptspi" "vmw_balloon" "vmwgfx" "vmw_vmci" "vmw_vsock_vmci_transport" "vmxnet3" "vsock"
```
