From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Sat, 23 Jun 2018 16:08:51 +0000
Message-ID: <42439.c399689500@nixpkgs.nixlore.dev>
In-Reply-To: <42439@nixpkgs.nixlore.dev>
References: <42439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42439#issuecomment-399689500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42439&attempt_id=a3af8ddc-e3c0-4c93-bf8c-bd7b755b3b2a)

Attempted: xmlsec

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/abvl1x7fq46597zs54989mzlbfs7fq6i-xmlsec-1.2.26/lib  /nix/store/abvl1x7fq46597zs54989mzlbfs7fq6i-xmlsec-1.2.26/bin
patching script interpreter paths in /nix/store/abvl1x7fq46597zs54989mzlbfs7fq6i-xmlsec-1.2.26
checking for references to /build in /nix/store/abvl1x7fq46597zs54989mzlbfs7fq6i-xmlsec-1.2.26...
shrinking RPATHs of ELF executables and libraries in /nix/store/4szb8cy3kf84a48zmsg5m9p3b386dsfy-xmlsec-1.2.26-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4szb8cy3kf84a48zmsg5m9p3b386dsfy-xmlsec-1.2.26-dev/lib  /nix/store/4szb8cy3kf84a48zmsg5m9p3b386dsfy-xmlsec-1.2.26-dev/bin
patching script interpreter paths in /nix/store/4szb8cy3kf84a48zmsg5m9p3b386dsfy-xmlsec-1.2.26-dev
/nix/store/4szb8cy3kf84a48zmsg5m9p3b386dsfy-xmlsec-1.2.26-dev/bin/xmlsec1-config: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4szb8cy3kf84a48zmsg5m9p3b386dsfy-xmlsec-1.2.26-dev...
```
