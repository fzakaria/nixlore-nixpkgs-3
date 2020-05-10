From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Sun, 10 May 2020 09:12:14 +0000
Message-ID: <85021.c626297241@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#issuecomment-626297241
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and bumped to 2020.508.2

@cole-h I've setup-ed an clean Arch Linux virtual machine but cannot reproduce the ALSA error. **Audio and video both works fine.** Is `LD_LIBRARY_PATH` set in your environment? (Mine is empty)

![Screenshot_20200510_165931](https://user-images.githubusercontent.com/14816024/81495143-b5e16a80-92e0-11ea-810c-fb3b41c3f33f.png)

Installed packages in my test environment:
```
> pacman -Qet
base 2-2
dhcpcd 9.0.2-1
gpicview 0.2.5-4
grub 2:2.04-6
lxappearance-obconf 0.2.3-2
lxde-common 0.99.2-2
lxdm 0.5.3-6
lxhotkey 0.1.0-2
lxinput 0.3.5-2
lxlauncher 0.2.5-3
lxmusic 0.4.7-2
lxpanel 0.10.0-1
lxrandr 0.3.2-1
lxsession 1:0.5.5-1
lxtask 0.1.9-1
lxterminal 0.3.2-2
openssh 8.2p1-3
pcmanfm 1.3.1-1
rsync 3.1.3-3
screenfetch 3.9.1-1
sudo 1.8.31.p1-1
vim 8.2.0717-2
```
