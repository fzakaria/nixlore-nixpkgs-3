From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox/unfree ATI drivers: Segementation fault
Date: Tue, 09 Feb 2016 15:18:14 +0000
Message-ID: <12893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12893
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ollie@nixos-desktop:~/nixpkgs]$ git rev-parse HEAD
e2324a9598ce6382bdf7565bdcdd8109057655eb

[ollie@nixos-desktop:~/nixpkgs]$ nix-build -A dropbox
/nix/store/5wrhzzzjvjjwwqfcbl2b0a7ysylrbjza-dropbox-3.12.6

[ollie@nixos-desktop:~/nixpkgs]$ ./result/bin/dropbox 
Alarm clock

[ollie@nixos-desktop:~/nixpkgs]$ ./result/bin/dropbox 
Segmentation fault

[ollie@nixos-desktop:~/nixpkgs]$ ./result/bin/dropbox 
Segmentation fault
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12893
