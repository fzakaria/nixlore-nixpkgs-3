From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libabw: 0.1.1 -> 0.1.2
Date: Tue, 27 Feb 2018 05:21:07 +0000
Message-ID: <35753.c368751050@nixpkgs.nixlore.dev>
In-Reply-To: <35753@nixpkgs.nixlore.dev>
References: <35753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35753#issuecomment-368751050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35753&attempt_id=1286eb71-aa9c-4045-95ed-07cd4eb3e549)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2
shrinking /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2/bin/abw2html
shrinking /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2/bin/abw2text
shrinking /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2/bin/abw2raw
shrinking /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2/lib/libabw-0.1.so.1.0.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2/lib  /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2/bin 
patching script interpreter paths in /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2
checking for references to /tmp/nix-build-libabw-0.1.2.drv-0 in /nix/store/dnqszp481y82724zpmcgag2glhs8n18s-libabw-0.1.2...
```
