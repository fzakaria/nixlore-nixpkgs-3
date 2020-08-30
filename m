From: "v0d1ch" <v0d1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Sun, 30 Aug 2020 20:25:08 +0000
Message-ID: <21796.c683466481@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-683466481
X-GitHub-Login: v0d1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the latest master version of hplip (6de4b96228e) and replaced the hplip version to the latest one and got the gui to start (gui also starts with 3.20.5 version btw). 
Problem is you can't select ppd file, the console shows _Empty file passed to function_ 

```
HP Linux Imaging and Printing System (ver. 3.20.6)
Printer/Fax Setup Utility ver. 9.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-root'
Searching... (bus=usb, search=(None), desc=0)
error: No PPD found for model laserjet_mfp_m28-m31 using old algorithm.
error: No appropriate print PPD file found for model hp_laserjet_mfp_m28-m31
Empty filename passed to function
```
