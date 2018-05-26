From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: init at 4.1.1
Date: Sat, 26 May 2018 14:22:12 +0000
Message-ID: <40794.c392264642@nixpkgs.nixlore.dev>
In-Reply-To: <40794@nixpkgs.nixlore.dev>
References: <40794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40794#issuecomment-392264642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40794&attempt_id=3e20c927-191b-4297-9294-bede187e9d71)

Attempted: mattermost-desktop

Partial log (click to expand)
```
100 57.7M  100 57.7M    0     0  3874k      0  0:00:15  0:00:15 --:--:-- 3573k
building '/nix/store/fm4p8vvsf1af2972qadkjy7p40jhph27-mattermost-desktop-4.1.1.drv'...
unpacking sources
unpacking source archive /nix/store/5i0ql8wqsv2m0f29dz45cmrqjwhf6lxm-mattermost-desktop-4.1.1-linux-x64.tar.gz
source root is mattermost-desktop-4.1.1
setting SOURCE_DATE_EPOCH to timestamp 1526567751 of file mattermost-desktop-4.1.1/resources/app.asar
installing
patching script interpreter paths in /nix/store/wj6asrmgp49f139wv2a7g9mhzrhdp7z9-mattermost-desktop-4.1.1/create_desktop_file.sh
/nix/store/wj6asrmgp49f139wv2a7g9mhzrhdp7z9-mattermost-desktop-4.1.1/create_desktop_file.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/wj6asrmgp49f139wv2a7g9mhzrhdp7z9-mattermost-desktop-4.1.1
```
