From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Mon, 20 May 2019 11:38:38 +0000
Message-ID: <61742.c493950315@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-493950315
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a runtime popup saying some games might not be supported. This might be related to my driver. It's a workstation so I haven't check the opengl installation. I was just wondering if it was a missing lutris component or just my deficient setup

Result from a nix-buil
```
/usr/bin/ldconfig: Can't open cache file /nix/store/xqs95fqkjb1kd102yjv5h5q57gcsafb3-glibc-2.27/etc/ld.so.cache
: No such file or directory
2019-05-20 20:27:39,501: Failed to get libraries from ldconfig: Command '['/usr/bin/ldconfig', '-p']' returned non-zero exit status 1.
2019-05-20 20:27:41,003: Running Lutris 0.5.2.1
2019-05-20 20:27:41,004: Running migration: fix_playtime
2019-05-20 20:27:41,005: Using nouveau
2019-05-20 20:27:41,005: Running Mesa driver 18.3.4 on NV137 (0x1cb1)
2019-05-20 20:27:41,005: GPU: 10DE:1CB1 10DE:11BC using nouveau drivers
2019-05-20 20:27:41,006: i386 libGL.so.1 missing (needed by opengl)
2019-05-20 20:27:41,006: x86_64 libGL.so.1 missing (needed by opengl)
2019-05-20 20:27:41,006: i386 libvulkan.so.1 missing (needed by vulkan)
2019-05-20 20:27:41,006: x86_64 libvulkan.so.1 missing (needed by vulkan)
2019-05-20 20:27:47,243: Vulkan is not available or your system isn't Vulkan capable
2019-05-20 20:27:51,285: Updating DXVK versions
2019-05-20 20:27:52,753: Runtime Ubuntu-18.04-i686 is not available locally
2019-05-20 20:27:52,754: Runtime Ubuntu-18.04-x86_64 is not available locally
2019-05-20 20:27:52,761: Runtime winetricks is not available locally
2019-05-20 20:27:52,762: Runtime x360ce is not available locally
2019-05-20 20:27:52,764: Runtime dumbxinputemu is not available locally
2019-05-20 20:27:52,767: Runtime gamecontrollerdb is not available locally
2019-05-20 20:27:52,772: Runtime steam is not available locally
2019-05-20 20:27:52,775: Runtime lib64 is not available locally
2019-05-20 20:27:52,778: Runtime lib32 is not available locally
2019-05-20 20:27:52,780: Runtime p7zip is not available locally
2019-05-20 20:27:52,885: Non existent path: /home/teto/.local/share/lutris/runtime/p7zip
2019-05-20 20:27:53,673: Non existent path: /home/teto/.local/share/lutris/runtime/gamecontrollerdb
2019-05-20 20:27:54,173: Non existent path: /home/teto/.local/share/lutris/runtime/winetricks
2019-05-20 20:27:54,173: Non existent path: /home/teto/.local/share/lutris/runtime/x360ce
2019-05-20 20:27:54,477: Non existent path: /home/teto/.local/share/lutris/runtime/dumbxinputemu
2019-05-20 20:27:56,783: Non existent path: /home/teto/.local/share/lutris/runtime/Ubuntu-18.04-i686
2019-05-20 20:27:56,785: Non existent path: /home/teto/.local/share/lutris/runtime/Ubuntu-18.04-x86_64
2019-05-20 20:27:56,910: Non existent path: /home/teto/.local/share/lutris/runtime/lib32
2019-05-20 20:27:57,206: Non existent path: /home/teto/.local/share/lutris/runtime/lib64
2019-05-20 20:27:58,727: Non existent path: /home/teto/.local/share/lutris/runtime/steam
2019-05-20 20:28:13,932: Runtime updated

```
