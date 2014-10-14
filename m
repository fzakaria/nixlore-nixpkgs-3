From: "ibeex" <ibeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpcap fails build on Darwin
Date: Tue, 14 Oct 2014 10:50:53 +0000
Message-ID: <4515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4515
X-GitHub-Login: ibeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building pcap-linux.o
gcc -fno-common -arch x86_64 -arch i386 -I.  -DHAVE_CONFIG_H  -D_U_="__attribute__((unused))" -g -O2 -c ./pcap-linux.c
./pcap-linux.c:137:22: fatal error: linux/if.h: No such file or directory
 #include <linux/if.h>
                      ^
compilation terminated.
make: *** [pcap-linux.o] Error 1
builder for ‘/nix/store/0vkmb47mya5r77afjgjwqjdnn07dgy25-libpcap-1.5.3.drv’ failed with exit code 2
error: build of ‘/nix/store/0vkmb47mya5r77afjgjwqjdnn07dgy25-libpcap-1.5.3.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4515
