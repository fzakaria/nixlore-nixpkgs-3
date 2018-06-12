From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc_pre: 1.1pre15 -> 1.1pre16
Date: Tue, 12 Jun 2018 19:43:12 +0000
Message-ID: <41897.c396709685@nixpkgs.nixlore.dev>
In-Reply-To: <41897@nixpkgs.nixlore.dev>
References: <41897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41897#issuecomment-396709685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41897&attempt_id=a6e99602-3a6a-432b-b446-9c8021e9f38b)

Attempted: tinc_pre

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jywlp129r3snwp033jf0nidcrm08854z-tinc-1.1pre16-man
gzipping man pages under /nix/store/jywlp129r3snwp033jf0nidcrm08854z-tinc-1.1pre16-man/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jywlp129r3snwp033jf0nidcrm08854z-tinc-1.1pre16-man
checking for references to /build in /nix/store/jywlp129r3snwp033jf0nidcrm08854z-tinc-1.1pre16-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/21c887kard1pmr3drpl08i50dr1gydhv-tinc-1.1pre16-info
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/21c887kard1pmr3drpl08i50dr1gydhv-tinc-1.1pre16-info
checking for references to /build in /nix/store/21c887kard1pmr3drpl08i50dr1gydhv-tinc-1.1pre16-info...
/nix/store/andy0w0df0n38mwrvj9zmn68gczvxqj2-tinc-1.1pre16
```
