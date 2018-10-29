From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 21:10:30 +0000
Message-ID: <49416.c434081469@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434081469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=53f11ba9-484d-4ffb-be54-49d4b098bcd7)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf' saved in '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/9c756dd6623eb3f13654b00758862d89.lua'
system          | lua | compiling '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/9c756dd6623eb3f13654b00758862d89.lua' into '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/9c756dd6623eb3f13654b00758862d89.luc'
system          | lua | dumping '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/9c756dd6623eb3f13654b00758862d89.lua' into '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/9c756dd6623eb3f13654b00758862d89.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/9c756dd6623eb3f13654b00758862d89.luc'
mtxrun          |
mtxrun          | elapsed lua time: 5.267 seconds

/nix/store/90vg6k4c6ddxllhivwq6pdmh9142b41w-texlive-combined-minimal-2018
/nix/store/cb7iq5iiqhyhpvpll8gwaz0qyg80yzg5-texlive-combined-full-2018
```
