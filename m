From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Tue, 12 Jan 2016 20:20:18 +0000
Message-ID: <6265.c171042344@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-171042344
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem with the latest image. Used UNetbootin to copy to usb-stick like described in manual.

`nixos-graphical-15.09.903.788f56a-x86_64-linux.iso`
and also
`nixos-graphical-16.03pre75088.b7ff030-x86_64-linux.iso`

hp dc7900 with elementary OS (Ubuntu 14.04 based) installed on HDD, BIOS boot
![img_4087](https://cloud.githubusercontent.com/assets/91113/12275625/65894b5e-b971-11e5-9daf-44f8f03de3dd.JPG)

Dell Laptop with i7, EFI boot
![img_4091](https://cloud.githubusercontent.com/assets/91113/12275722/ef6aea26-b971-11e5-9c56-0cccb5d3cadb.JPG)

Macbook Pro (Retina), Mac EFI boot
![img_4092](https://cloud.githubusercontent.com/assets/91113/12275732/039fd11e-b972-11e5-9b2b-43703d17a0ad.JPG)

That problem is solved by renaming Volume to `NIXOS_ISO` on EFI boot.
