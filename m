From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 17:11:04 +0000
Message-ID: <47426.c425170911@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425170911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=5f69938b-052b-43fe-82fd-0a8367d7d627)

Attempted: texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caches | hashing tree '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf', hash '65e2a1b2b7d61c1ea72608e760a5a6ab'
resolvers       | caching | preparing 'files' for '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf' saved in '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/65e2a1b2b7d61c1ea72608e760a5a6ab.lua'
system          | lua | compiling '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/65e2a1b2b7d61c1ea72608e760a5a6ab.lua' into '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/65e2a1b2b7d61c1ea72608e760a5a6ab.luc'
system          | lua | dumping '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/65e2a1b2b7d61c1ea72608e760a5a6ab.lua' into '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/65e2a1b2b7d61c1ea72608e760a5a6ab.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/65e2a1b2b7d61c1ea72608e760a5a6ab.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.404 seconds

/nix/store/qa2ry2n0bbg7sisf76mxl7ad6ljh7i0f-texlive-combined-context-2018
```
