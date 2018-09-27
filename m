From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 17:54:46 +0000
Message-ID: <47426.c425185440@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425185440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=ceceee68-141c-4bf9-85be-440a066f9d99)

Attempted: texlive.combined.scheme-basic, texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf' saved in '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/5e7133f1d74531bc9d61ff0876c83db7.lua'
system          | lua | compiling '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/5e7133f1d74531bc9d61ff0876c83db7.lua' into '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/5e7133f1d74531bc9d61ff0876c83db7.luc'
system          | lua | dumping '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/5e7133f1d74531bc9d61ff0876c83db7.lua' into '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/5e7133f1d74531bc9d61ff0876c83db7.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/5e7133f1d74531bc9d61ff0876c83db7.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.128 seconds

/nix/store/c75c331wz7r5a1b9a5g1bqm9l3gx1z02-texlive-combined-basic-2018
/nix/store/j27d0qbn93dcrrxqi0bbvskdvfs8p4iy-texlive-combined-context-2018
```
