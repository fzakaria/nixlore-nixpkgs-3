From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 19:44:01 +0000
Message-ID: <49416.c434051902@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434051902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=fc4fe523-89c6-473e-a571-dccb00f2d08d)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf' saved in '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d0d09337caf5954c68c1aa590de77f11.lua'
system          | lua | compiling '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d0d09337caf5954c68c1aa590de77f11.lua' into '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d0d09337caf5954c68c1aa590de77f11.luc'
system          | lua | dumping '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d0d09337caf5954c68c1aa590de77f11.lua' into '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d0d09337caf5954c68c1aa590de77f11.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/d0d09337caf5954c68c1aa590de77f11.luc'
mtxrun          |
mtxrun          | elapsed lua time: 4.847 seconds

/nix/store/ziaspb0dywba64gdxlbsjzxgz2m2fdrr-texlive-combined-minimal-2018
/nix/store/549q90zklf8xbbfjk60wj8rryi73jnky-texlive-combined-full-2018
```
