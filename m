From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice build failure
Date: Sat, 22 Mar 2014 16:39:11 +0000
Message-ID: <2002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2002
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking for jakarta-ant... no
checking for ant... /nix/store/y6ncsi71j48lwbl4p3hivca7z2xdqmss-ant-1.9.3/bin/ant
checking if /nix/store/y6ncsi71j48lwbl4p3hivca7z2xdqmss-ant-1.9.3/bin/ant works... Ant works
checking Ant lib directory... configure: error: Ant libraries not found!
Error running configure at ./autogen.sh line 192.
builder for `/nix/store/26lhbxgciam9y7ad834k3fqhlyr7ksaa-libreoffice-4.0.5.2.drv' failed with exit code 25
error: build of `/nix/store/26lhbxgciam9y7ad834k3fqhlyr7ksaa-libreoffice-4.0.5.2.drv' failed
```

I'm not sure if this has anything to do with me using chroot builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2002
