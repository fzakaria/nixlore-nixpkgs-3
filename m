From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5Full broken on master and release-16.09
Date: Tue, 06 Sep 2016 16:33:51 +0000
Message-ID: <18367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18367
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-build -A qt5Full
these derivations will be built:
  /nix/store/wrl9v5rygw4ackxw4h2nln46nll9i5cf-qt-5.6.1-1.drv
building path(s) ‘/nix/store/1ak5cvnmvnmsbxbgl58mbrhfwr657xrb-qt-5.6.1-1’
cp: cannot stat '/nix/store/pjw2nfhk6plffb1imyznnjbsq4sfvv4l-qtbase-5.6.1-1/bin/qmake': No such file or directory
builder for ‘/nix/store/wrl9v5rygw4ackxw4h2nln46nll9i5cf-qt-5.6.1-1.drv’ failed with exit code 1
error: build of ‘/nix/store/wrl9v5rygw4ackxw4h2nln46nll9i5cf-qt-5.6.1-1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18367
