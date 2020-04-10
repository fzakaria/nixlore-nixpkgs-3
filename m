From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "Revert "iso-image: normalize volumeID"", iso-image: make $ARCH shorter
Date: Fri, 10 Apr 2020 00:26:16 +0000
Message-ID: <84865.c611815718@nixpkgs.nixlore.dev>
In-Reply-To: <84865@nixpkgs.nixlore.dev>
References: <84865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84865#issuecomment-611815718
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isoinfo of a new aarch64-image
```
isoinfo -d -i ./result/iso/nixos-minimal-20.09pre130979.gfedcba-aarch64-linux.iso 
Setting input-charset to 'UTF-8' from locale.
CD-ROM is in ISO 9660 format
System id: 
Volume id: nixos-minimal-20.09-aarch64
Volume set id: 
Publisher id: NIXOS
Data preparer id: XORRISO-1.5.2 2019.10.26.180001, LIBISOBURN-1.5.2, LIBISOFS-1.5.2, LIBBURN-1.5.2
Application id: NIXOS
Copyright File id: 
Abstract File id: 
Bibliographic File id: 
Volume set size is: 1
Volume set sequence number is: 1
Logical block size is: 2048
Volume size is: 288511
El Torito VD version 1 found, boot catalog is in sector 44

Joliet with UCS level 3 found.
SUSP signatures version 1 found
Rock Ridge signatures version 1 found
Rock Ridge id 'RRIP_1991A'
Eltorito validation header:
    Hid 1
    Arch 239 (Unknown Arch)
    ID ''
    Cksum AA 66 OK
    Key 55 AA
    Eltorito defaultboot header:
        Bootid 88 (bootable)
        Boot media 0 (No Emulation Boot)
        Load segment 0
        Sys type 0
        Nsect 0
        Bootoff 2D 45
