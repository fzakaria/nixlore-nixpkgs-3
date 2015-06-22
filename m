From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [grub] "set gfxmode=640x480" should become "set gfxmode=auto"
Date: Mon, 22 Jun 2015 16:36:28 +0000
Message-ID: <5514.c114173311@nixpkgs.nixlore.dev>
In-Reply-To: <5514@nixpkgs.nixlore.dev>
References: <5514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5514#issuecomment-114173311
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which one is it?

```
$ nixos-option boot.loader.grub
This attribute set contains:
bootDevice
configurationLimit
configurationName
copyKernels
default
device
devices
efiSupport
enable
enableCryptodisk
extraConfig
extraEntries
extraEntriesBeforeNixOS
extraFiles
extraPerEntryConfig
extraPrepareConfig
fsIdentifier
ipxe
memtest86
mirroredBoots
splashImage
timeout
version
zfsSupport
```
