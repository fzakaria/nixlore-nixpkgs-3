From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 19:22:14 +0000
Message-ID: <49416.c434045144@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434045144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=c848a25f-5c87-43e6-8a81-617ca2b7c2d1)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf' saved in '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/70039cb0a869385816e10015d9d8adad.lua'
system          | lua | compiling '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/70039cb0a869385816e10015d9d8adad.lua' into '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/70039cb0a869385816e10015d9d8adad.luc'
system          | lua | dumping '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/70039cb0a869385816e10015d9d8adad.lua' into '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/70039cb0a869385816e10015d9d8adad.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/70039cb0a869385816e10015d9d8adad.luc'
mtxrun          |
mtxrun          | elapsed lua time: 2.993 seconds

/nix/store/4s5m6mcc48ln4nnfqv8zz18bl8pra85l-texlive-combined-minimal-2018
/nix/store/zq4573dqrgw0n89j8c4wwwrggxfn0fx4-texlive-combined-full-2018
```
