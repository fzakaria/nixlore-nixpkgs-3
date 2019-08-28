From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.04-rc1 -> 2.04
Date: Wed, 28 Aug 2019 20:55:46 +0000
Message-ID: <67622.r281097682@nixpkgs.nixlore.dev>
In-Reply-To: <67622@nixpkgs.nixlore.dev>
References: <67622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67622#pullrequestreview-281097682
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 fails, but broken on master)
diff LGTM
binaries seem to work

```
[21 built (1 failed), 258 copied (924.7 MiB), 227.5 MiB DL]
error: build of '/nix/store/xlplllqg0yngg837ccwcr6rg90vsfzrx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67622
1 package failed to build:
deepin.deepin-wm

19 package were build:
deepin.dde-api deepin.dde-control-center deepin.dde-daemon deepin.dde-dock deepin.dde-file-manager deepin.dde-launcher deepin.dde-session-ui deepin.deepin-desktop-base deepin.deepin-desktop-schemas deepin.deepin-metacity deepin.deepin-mutter deepin.deepin-wallpapers grub2 grub2_efi grub2_light grub2_pvgrub_image grub2_xen os-prober woeusb
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
