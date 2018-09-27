From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 20:00:42 +0000
Message-ID: <47426.c425223783@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425223783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=5d1c77a7-5378-4385-a17d-4d54039fa982)

Attempted: texlive.combined.scheme-basic, texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf' saved in '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/0f1df28a34ba842b24ca883ee4fc9c9a.lua'
system          | lua | compiling '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/0f1df28a34ba842b24ca883ee4fc9c9a.lua' into '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/0f1df28a34ba842b24ca883ee4fc9c9a.luc'
system          | lua | dumping '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/0f1df28a34ba842b24ca883ee4fc9c9a.lua' into '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/0f1df28a34ba842b24ca883ee4fc9c9a.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/0f1df28a34ba842b24ca883ee4fc9c9a.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.816 seconds

/nix/store/5bywhxgswwii9ikjzj8iykgpj1m231my-texlive-combined-basic-2018
/nix/store/p0wags3ypn620yayzw4zdp1rmkj94fky-texlive-combined-context-2018
```
