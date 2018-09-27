From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 17:38:31 +0000
Message-ID: <47426.c425179777@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425179777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=426b60bd-7aa3-4e75-af55-8d0d960c95c6)

Attempted: texlive.combined.scheme-basic, texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf' saved in '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/bed0744e5db2ee799e4a3e336a57356e.lua'
system          | lua | compiling '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/bed0744e5db2ee799e4a3e336a57356e.lua' into '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/bed0744e5db2ee799e4a3e336a57356e.luc'
system          | lua | dumping '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/bed0744e5db2ee799e4a3e336a57356e.lua' into '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/bed0744e5db2ee799e4a3e336a57356e.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/bed0744e5db2ee799e4a3e336a57356e.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.172 seconds

/nix/store/6dn3aa3ja5z88wxm0wyhiwynv8yn7rjd-texlive-combined-basic-2018
/nix/store/1n3rzl1468ri971g1078lypi3237f1wk-texlive-combined-context-2018
```
