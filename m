From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcurve: init at 1.9
Date: Mon, 12 Nov 2018 04:18:29 +0000
Message-ID: <49356.c437749226@nixpkgs.nixlore.dev>
In-Reply-To: <49356@nixpkgs.nixlore.dev>
References: <49356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49356#issuecomment-437749226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49356&attempt_id=56a32f44-dc71-4bd8-8c1f-bd19eeb63cde)

Attempted: qtcurve

Partial log (click to expand)
```
shrinking /nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9/lib/libqtcurve-utils.so.2.0
shrinking /nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9/lib/qt-5.11/plugins/styles/qtcurve.so
shrinking /nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9/lib/qt-5.11/plugins/kstyle_qtcurve5_config.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9/lib
patching script interpreter paths in /nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9
/nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9/share/themes/QtCurve/gtk-2.0/map_kde_icons.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/21dv04dj2hxs2hf8vn36rn2f7xjwdg90-qtcurve-1.9...
postPatchMkspecs
postPatchMkspecs
```
