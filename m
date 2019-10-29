From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.libqtxdg: 3.3.1 -> 3.4.0
Date: Tue, 29 Oct 2019 06:30:51 +0000
Message-ID: <72182.r308295534@nixpkgs.nixlore.dev>
In-Reply-To: <72182@nixpkgs.nixlore.dev>
References: <72182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72182#pullrequestreview-308295534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
executables appear to work (not much testing)

```
[24 built (1 failed), 119 copied (568.8 MiB), 157.7 MiB DL]
error: build of '/nix/store/9q23f2pq6brgbpl041463kz1c940nmh1-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72182
1 package are marked as broken and were skipped:
deepin.deepin-wm

2 package failed to build:
deepin.dde-file-manager deepin.deepin-terminal

22 package were build:
deepin.dde-control-center deepin.deepin-image-viewer deepin.deepin-menu deepin.deepin-screenshot deepin.deepin-shortcut-viewer deepin.qt5integration lxqt.liblxqt lxqt.libqtxdg lxqt.lxqt-about lxqt.lxqt-admin lxqt.lxqt-config lxqt.lxqt-globalkeys lxqt.lxqt-notificationd lxqt.lxqt-openssh-askpass lxqt.lxqt-panel lxqt.lxqt-policykit lxqt.lxqt-powermanagement lxqt.lxqt-qtplugin lxqt.lxqt-runner lxqt.lxqt-session lxqt.lxqt-sudo lxqt.screengrab
```

I would switch the platform to linux though, it makes no mention of it supporting darwin.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
