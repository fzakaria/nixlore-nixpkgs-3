From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Wed, 14 Mar 2018 07:22:45 +0000
Message-ID: <32588.c372927492@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-372927492
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok where do you add `sleep` configuration? I have the same `stage 1 failed` problem with `BTRFS RAID 1` when trying to use master's `HEAD`.

I didn't remember change anything `configruation.nix` nor `hardware-configuration.nix`.

The latest working snapshot that bootable for me is 9b25b93

~~~~
 sudo nixos-rebuild -I nixpkgs="https://github.com/NixOS/nixpkgs/archive/9b25b9347d97caf55732213dbf45653f866f8114.tar.gz" switch
~~~~
