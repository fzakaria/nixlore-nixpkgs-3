From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigz: 2.3.4 -> 2.4
Date: Fri, 09 Mar 2018 16:57:08 +0000
Message-ID: <36668.c371872776@nixpkgs.nixlore.dev>
In-Reply-To: <36668@nixpkgs.nixlore.dev>
References: <36668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36668#issuecomment-371872776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36668&attempt_id=f93fbfe4-1b91-48d3-8f76-687a44da77b3)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4
shrinking /nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4/bin/pigz
gzipping man pages under /nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4/bin 
patching script interpreter paths in /nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4
checking for references to /tmp/nix-build-pigz-2.4.drv-0 in /nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4...
/nix/store/j8izqqx03n8aqqab57sybxkv483xfz05-pigz-2.4
```
