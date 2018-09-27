From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 18:18:42 +0000
Message-ID: <47426.c425193437@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425193437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=6faff292-e646-411c-9c15-2c75692fcc3c)

Attempted: texlive.combined.scheme-basic, texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf' saved in '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/f2e119451f7069bae61f2d403d6bc852.lua'
system          | lua | compiling '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/f2e119451f7069bae61f2d403d6bc852.lua' into '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/f2e119451f7069bae61f2d403d6bc852.luc'
system          | lua | dumping '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/f2e119451f7069bae61f2d403d6bc852.lua' into '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/f2e119451f7069bae61f2d403d6bc852.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/f2e119451f7069bae61f2d403d6bc852.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.407 seconds

/nix/store/vq0l4yan7lc1fa1ic94ad7xpmpwb1l14-texlive-combined-basic-2018
/nix/store/9gacvrzg81l7ypn2xjqazzry3v8z17rp-texlive-combined-context-2018
```
