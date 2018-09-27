From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 20:00:43 +0000
Message-ID: <47426.c425223788@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425223788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=d5e99476-0967-4136-a547-3356660ae687)

Attempted: texlive.combined.scheme-context

Partial log (click to expand)
```
resolvers       | caches | hashing tree '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf', hash 'c30312e9d38ab83340031f4b3f6def3b'
resolvers       | caching | preparing 'files' for '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf' saved in '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/c30312e9d38ab83340031f4b3f6def3b.lua'
system          | lua | compiling '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/c30312e9d38ab83340031f4b3f6def3b.lua' into '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/c30312e9d38ab83340031f4b3f6def3b.luc'
system          | lua | dumping '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/c30312e9d38ab83340031f4b3f6def3b.lua' into '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/c30312e9d38ab83340031f4b3f6def3b.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/c30312e9d38ab83340031f4b3f6def3b.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.734 seconds

/nix/store/267abiz8x32swa7rgy59jxqqgrzp4pdm-texlive-combined-context-2018
```
