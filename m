From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 21:29:26 +0000
Message-ID: <49416.c434087502@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434087502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=633bdadc-3e2b-4f23-b54c-d69f13c34a20)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caches | hashing tree '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf', hash '84e148dd58cd4a85174d7197ed51e48a'
resolvers       | caching | preparing 'files' for '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf' saved in '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/84e148dd58cd4a85174d7197ed51e48a.lua'
system          | lua | compiling '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/84e148dd58cd4a85174d7197ed51e48a.lua' into '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/84e148dd58cd4a85174d7197ed51e48a.luc'
system          | lua | dumping '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/84e148dd58cd4a85174d7197ed51e48a.lua' into '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/84e148dd58cd4a85174d7197ed51e48a.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/c0zqswdp2pfhdhs5n2nk5ilpama8fg2h-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/84e148dd58cd4a85174d7197ed51e48a.luc'
mtxrun          |
mtxrun          | elapsed lua time: 5.245 seconds

error: build of '/nix/store/5x2l2l0p973zfy0ivl17ppw8fbxzaqzi-texlive-combined-minimal-2018.drv' failed
```
