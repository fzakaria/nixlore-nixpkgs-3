From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Wed, 29 Aug 2018 13:30:15 +0000
Message-ID: <33686.c416953861@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-416953861
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building I get this output:

```
isohybrid: Warning: more than 1024 cylinders: 1102
isohybrid: Not all BIOSes will be able to boot this device
```

wonder the impacts of that.

_reboots_

 - dell xps 9560: hidpi options work nicely
 - support for rotating the screen is a nice touch
 - macbook pro late 2013 retina 15" hipdi options don't work
 - ~7yrold amd motherboard I think: booted fine but none of the fancy options showed up, which isn't problematic.
 - pcengines apu2c: couldn't get it to boot the disk image, but that isn't the disk images' fault. A shame since it is a serial-only device with no graphical capabilities. If anyone has ideas / suggestions on how to do this, please let me (cc @fpletz @globin @disassembler @andir who I believe have these too)
