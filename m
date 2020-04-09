From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scanimage segfault
Date: Thu, 09 Apr 2020 12:22:54 +0000
Message-ID: <84806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84806
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

With
```
hardware.sane.enable = true;
```

I get:

```
scanimage -L  
scanimage: error while loading libusb-1.0.so.0 from libusb-0.1.so.4: libusb-1.0.so.0: cannot open shared object file: No such file or directory
[1]    22999 segmentation fault (core dumped)  scanimage -L
```

This blocks me from working on https://github.com/NixOS/nixpkgs/issues/84802

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84806
