From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 17:52:07 +0000
Message-ID: <47426.c425184546@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425184546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=342696e1-4788-4e50-93f9-3bb837d61633)

Attempted: texlive.combined.scheme-basic, texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf' saved in '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/8c75014e8cc1d1615bd4316c8c250b40.lua'
system          | lua | compiling '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/8c75014e8cc1d1615bd4316c8c250b40.lua' into '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/8c75014e8cc1d1615bd4316c8c250b40.luc'
system          | lua | dumping '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/8c75014e8cc1d1615bd4316c8c250b40.lua' into '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/8c75014e8cc1d1615bd4316c8c250b40.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/8c75014e8cc1d1615bd4316c8c250b40.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.170 seconds

/nix/store/2wcfzkv9a28rqahn6mdjiy1dnzhk65ak-texlive-combined-basic-2018
/nix/store/k1c3jwg4jbxmcakjd99z8g2357b1s62i-texlive-combined-context-2018
```
