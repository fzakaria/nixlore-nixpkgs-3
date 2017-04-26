From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx-engines.mozc: 2.17.2313.102.1 -> 2.18.2612.102.1 and other minor fcitx packages updates
Date: Wed, 26 Apr 2017 11:26:41 +0000
Message-ID: <25237.c297367174@nixpkgs.nixlore.dev>
In-Reply-To: <25237@nixpkgs.nixlore.dev>
References: <25237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25237#issuecomment-297367174
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after cloning 'ericsagnes:pkg-update/fcitx-related' and running `sudo nixos-rebuild switch -I /path/to/repo`, switching input methods still doesn't work in chromium with the same error:
```
Apr 26 20:20:47 dn xsession[1520]: [1766:1766:0426/202047.687897:ERROR:browser_main_loop.cc(279)] Gtk: GModule (/nix/store/5a65dlh0pbnyszq7y2q63ykqq84g08qz-fcitx-with-plugins-4.2.9.1/lib/gt
Apr 26 20:20:47 dn xsession[1520]: [1766:1766:0426/202047.687930:ERROR:browser_main_loop.cc(279)] Gtk: Loading IM context type 'fcitx' faile
```
