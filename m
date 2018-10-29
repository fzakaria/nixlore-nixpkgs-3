From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 20:48:01 +0000
Message-ID: <49416.c434073712@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434073712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=7f03c7eb-595c-4c4e-a8f7-8c2c3f9a0379)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf' saved in '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d6c5acb2b232f09407fec96022fa748b.lua'
system          | lua | compiling '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d6c5acb2b232f09407fec96022fa748b.lua' into '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d6c5acb2b232f09407fec96022fa748b.luc'
system          | lua | dumping '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d6c5acb2b232f09407fec96022fa748b.lua' into '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d6c5acb2b232f09407fec96022fa748b.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d6c5acb2b232f09407fec96022fa748b.luc'
mtxrun          |
mtxrun          | elapsed lua time: 5.263 seconds

/nix/store/xr2yfr529pjcys96j3xacqlsf3acs5gx-texlive-combined-minimal-2018
/nix/store/pfag3lwgjqpms5rc126sbpab5r6mi1ay-texlive-combined-full-2018
```
