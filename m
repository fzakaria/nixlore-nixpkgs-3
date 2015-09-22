From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Tue, 22 Sep 2015 01:44:05 +0000
Message-ID: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the proprietary ati catalyst drivers and there is a store collision between :

```
ati-drivers-15.7-4.1.7/lib/xorg/modules/extensions/libglx.so' and xorg-server-1.17.2/lib/xorg/modules/extensions/libglx.so
```

Is there any way to fix this without just deleting xorg-server-1.17.2/lib/xorg/modules/extensions/libglx.so if ati-drivers are installed?
Would linking do it?
I am asking because I have a weird bug where the xserver will not start after a rebuild boot and I have to reboot the machine again and then it does.
Tnx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9993
