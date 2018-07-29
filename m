From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lxqt: 0.12.0 -> 0.13.0
Date: Sun, 29 Jul 2018 18:42:45 +0000
Message-ID: <40982.c408697148@nixpkgs.nixlore.dev>
In-Reply-To: <40982@nixpkgs.nixlore.dev>
References: <40982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40982#issuecomment-408697148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40982&attempt_id=e058d303-ccbd-4a53-96ab-596669d85973)

Attempted: lxqt.lxqt-panel, lxqt.lxqt-session, pcmanfm-qt, lxqt.lxqt-config

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6vkh1r2c19g96ya3kf0sdkz1s24bpj0-lxqt-panel-0.13.0/lib  /nix/store/h6vkh1r2c19g96ya3kf0sdkz1s24bpj0-lxqt-panel-0.13.0/bin
patching script interpreter paths in /nix/store/h6vkh1r2c19g96ya3kf0sdkz1s24bpj0-lxqt-panel-0.13.0
checking for references to /build in /nix/store/h6vkh1r2c19g96ya3kf0sdkz1s24bpj0-lxqt-panel-0.13.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/h6vkh1r2c19g96ya3kf0sdkz1s24bpj0-lxqt-panel-0.13.0
/nix/store/2xmknl1arxlc10ns3xgxi491cqfn6h11-lxqt-session-0.13.0
/nix/store/h772jnpfi567zgpmfmasqm97g8ds96bv-pcmanfm-qt-0.13.0
/nix/store/y246m6grswd3g9gpxwkji6nvmlqj9wim-lxqt-config-0.13.0
```
