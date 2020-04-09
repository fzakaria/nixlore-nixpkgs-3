From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brscan4 scanimage segfault
Date: Thu, 09 Apr 2020 14:33:28 +0000
Message-ID: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After enabling brscan4 as described here: https://nixos.wiki/wiki/Scanners#Brother
`scanimage -L` produces this segfault:
```
scanimage: error while loading libusb-1.0.so.0 from libusb-0.1.so.4: libusb-1.0.so.0: cannot open shared object file: No such file or directory
[1]    18263 segmentation fault (core dumped)  scanimage -L
```
@jraygauthier do you have any idea why?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84819
