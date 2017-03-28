From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCF fonts no longer selectable via lxappearance or via termite config
Date: Tue, 28 Mar 2017 15:11:09 +0000
Message-ID: <22607.c289801923@nixpkgs.nixlore.dev>
In-Reply-To: <22607@nixpkgs.nixlore.dev>
References: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607#issuecomment-289801923
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same thing today. I have a list like
`fc-list | grep -i terminus` gives
```
/nix/store/znkxgnf6lbpxingn17190z3982l974l1-terminus-font-4.40/share/fonts/terminus/ter-x14n.pcf.gz: xos4 Terminus:style=Regular
/nix/store/znkxgnf6lbpxingn17190z3982l974l1-terminus-font-4.40/share/fonts/terminus/ter-116n.pcf.gz: xos4 Terminus:style=Regular
/nix/store/znkxgnf6lbpxingn17190z3982l974l1-terminus-font-4.40/share/fonts/terminus/ter-x24n.pcf.gz: xos4 Terminus:style=Regular
```
The correct font name to use is now `xos4 Terminus`.
