From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 20:37:34 +0000
Message-ID: <49416.c434070099@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434070099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=b53bb8a8-5f6f-4e61-b341-db665f11f3f7)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf' saved in '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/487e6d26203893cf889c2e1a4f3d7d1d.lua'
system          | lua | compiling '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/487e6d26203893cf889c2e1a4f3d7d1d.lua' into '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/487e6d26203893cf889c2e1a4f3d7d1d.luc'
system          | lua | dumping '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/487e6d26203893cf889c2e1a4f3d7d1d.lua' into '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/487e6d26203893cf889c2e1a4f3d7d1d.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/487e6d26203893cf889c2e1a4f3d7d1d.luc'
mtxrun          |
mtxrun          | elapsed lua time: 2.785 seconds

/nix/store/9g295s8lljjd8v5a0gcrg8sa9p0pbhw1-texlive-combined-minimal-2018
/nix/store/6vhp91sk5l8ww6i2zkj7aj84mfn4npww-texlive-combined-full-2018
```
