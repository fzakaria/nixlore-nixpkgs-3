From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 18.03/haproxy 1.8.9
Date: Mon, 04 Jun 2018 20:21:31 +0000
Message-ID: <41465.c394485857@nixpkgs.nixlore.dev>
In-Reply-To: <41465@nixpkgs.nixlore.dev>
References: <41465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41465#issuecomment-394485857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41465&attempt_id=a1710f69-699f-439d-bb51-32d97b7ee6b2)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/doc to /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9
shrinking /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/sbin/haproxy
gzipping man pages under /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/sbin
patching script interpreter paths in /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9
checking for references to /build in /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9...
moving /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/sbin/* to /nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9/bin
/nix/store/il2lddni16f59gba9h49py6ln1zi27qv-haproxy-1.8.9
```
