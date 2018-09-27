From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 20:00:41 +0000
Message-ID: <47426.c425223773@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425223773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=b1002220-1a20-45bc-b959-652dbe7cdf77)

Attempted: texlive.combined.scheme-basic, texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf' saved in '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/3fc4aede3e9f097766dec596d1d6bbb8.lua'
system          | lua | compiling '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/3fc4aede3e9f097766dec596d1d6bbb8.lua' into '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/3fc4aede3e9f097766dec596d1d6bbb8.luc'
system          | lua | dumping '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/3fc4aede3e9f097766dec596d1d6bbb8.lua' into '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/3fc4aede3e9f097766dec596d1d6bbb8.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/3fc4aede3e9f097766dec596d1d6bbb8.luc'
mtxrun          |
mtxrun          | elapsed lua time: 1.109 seconds

/nix/store/786jljv8y8gbibh04l8r8yfvwzlhfhk2-texlive-combined-basic-2018
/nix/store/8q3pjvbga05qp1wpmgfrlgqk6hjvsc9s-texlive-combined-context-2018
```
