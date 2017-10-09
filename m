From: "abcdw" <abcdw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avr/pgmspace.h: No such file or directory
Date: Mon, 09 Oct 2017 12:24:06 +0000
Message-ID: <30249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30249
X-GitHub-Login: abcdw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After avrgcc libc binutils was splitted I can't build qmk firmware.
It hangs with following error:
```
In file included from keyboards/atreus/atreus.h:4:0,                                                                                                                                          
                 from keyboards/atreus/atreus.c:1:
./quantum/quantum.h:20:26: fatal error: avr/pgmspace.h: No such file or directory
compilation terminated.
```

### Steps to reproduce
git clone https://github.com/qmk/qmk_firmware.git
cd qmk_firmware
make atreus

## Technical details

* System: 17.09.1535.1fdca25ee8 (Hummingbird)                                                                                                                                                           
* Nix version: nix-env (Nix) 1.11.15                                                                                                                                                                         
* Nixpkgs version: "17.09.1535.1fdca25ee8"                                                                                                                                                                       
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30249
