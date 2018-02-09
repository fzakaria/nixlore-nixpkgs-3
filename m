From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: fix building on darwin
Date: Fri, 09 Feb 2018 16:00:52 +0000
Message-ID: <34765.c364475366@nixpkgs.nixlore.dev>
In-Reply-To: <34765@nixpkgs.nixlore.dev>
References: <34765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34765#issuecomment-364475366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34765&attempt_id=b8669148-2e9b-4818-bd91-fcea4099cf77)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5qc5icrrd0q30mw2rxapiah3a7nc5d9-libproxy-0.4.15/lib  /nix/store/i5qc5icrrd0q30mw2rxapiah3a7nc5d9-libproxy-0.4.15/libexec  /nix/store/i5qc5icrrd0q30mw2rxapiah3a7nc5d9-libproxy-0.4.15/bin 
patching script interpreter paths in /nix/store/i5qc5icrrd0q30mw2rxapiah3a7nc5d9-libproxy-0.4.15
checking for references to /tmp/nix-build-libproxy-0.4.15.drv-0 in /nix/store/i5qc5icrrd0q30mw2rxapiah3a7nc5d9-libproxy-0.4.15...
shrinking RPATHs of ELF executables and libraries in /nix/store/8n6a9syvg2ir71afd5zxcypbn6264r7v-libproxy-0.4.15-dev
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8n6a9syvg2ir71afd5zxcypbn6264r7v-libproxy-0.4.15-dev/lib 
patching script interpreter paths in /nix/store/8n6a9syvg2ir71afd5zxcypbn6264r7v-libproxy-0.4.15-dev
checking for references to /tmp/nix-build-libproxy-0.4.15.drv-0 in /nix/store/8n6a9syvg2ir71afd5zxcypbn6264r7v-libproxy-0.4.15-dev...
/nix/store/i5qc5icrrd0q30mw2rxapiah3a7nc5d9-libproxy-0.4.15
```
