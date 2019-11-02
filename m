From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.libqtxdg: 3.3.1 -> 3.4.0
Date: Sat, 02 Nov 2019 20:36:16 +0000
Message-ID: <72182.r310787685@nixpkgs.nixlore.dev>
In-Reply-To: <72182@nixpkgs.nixlore.dev>
References: <72182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72182#pullrequestreview-310787685
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are broken on master)
diff LGTM
commits LGTM

```
[24 built (1 failed), 91 copied (551.4 MiB), 162.4 MiB DL]
error: build of '/nix/store/966qihw11zj9kpwng4z4cifcfrjv8lpd-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72182
2 package failed to build:
deepin.dde-file-manager deepin.deepin-terminal

23 package were build:
deepin.dde-control-center deepin.dde-kwin deepin.deepin-image-viewer deepin.deepin-menu deepin.deepin-screenshot deepin.deepin-shortcut-viewer deepin.qt5integration lxqt.liblxqt lxqt.libqtxdg lxqt.lxqt-about lxqt.lxqt-admin lxqt.lxqt-config lxqt.lxqt-globalkeys lxqt.lxqt-notificationd lxqt.lxqt-openssh-askpass lxqt.lxqt-panel lxqt.lxqt-policykit lxqt.lxqt-powermanagement lxqt.lxqt-qtplugin lxqt.lxqt-runner lxqt.lxqt-session lxqt.lxqt-sudo lxqt.screengrab
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
