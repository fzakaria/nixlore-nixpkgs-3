From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylpheed: 3.6.0 -> 3.7.0
Date: Thu, 29 Mar 2018 17:55:41 +0000
Message-ID: <38055.c377319420@nixpkgs.nixlore.dev>
In-Reply-To: <38055@nixpkgs.nixlore.dev>
References: <38055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38055#issuecomment-377319420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38055&attempt_id=fdb4e9ef-aace-4722-91c5-b6547f8d3b48)

Attempted: sylpheed

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0
shrinking /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0/bin/sylpheed
shrinking /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0/lib/libsylpheed-plugin-0.so.1.3.0
shrinking /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0/lib/libsylph-0.so.1.3.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0/lib  /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0/bin
patching script interpreter paths in /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0
checking for references to /build in /nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0...
/nix/store/0x60ihf944hl56j9m2wf5mhsvlm3zks9-sylpheed-3.7.0
```
