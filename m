From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Mon, 29 Jan 2018 01:38:21 +0000
Message-ID: <34083.r92076074@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#pullrequestreview-92076074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083)

Partial log (click to expand)
```
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gkhfqwxi7v157rx73jglfcnxzanhwdk5-librsvg-2.42.0/lib  /nix/store/gkhfqwxi7v157rx73jglfcnxzanhwdk5-librsvg-2.42.0/bin 
patching script interpreter paths in /nix/store/gkhfqwxi7v157rx73jglfcnxzanhwdk5-librsvg-2.42.0
checking for references to /tmp/nix-build-librsvg-2.42.0.drv-0 in /nix/store/gkhfqwxi7v157rx73jglfcnxzanhwdk5-librsvg-2.42.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/dfz55hgzhznnqj3dybpc8bszg0akj514-librsvg-2.42.0-dev
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfz55hgzhznnqj3dybpc8bszg0akj514-librsvg-2.42.0-dev/lib 
patching script interpreter paths in /nix/store/dfz55hgzhznnqj3dybpc8bszg0akj514-librsvg-2.42.0-dev
checking for references to /tmp/nix-build-librsvg-2.42.0.drv-0 in /nix/store/dfz55hgzhznnqj3dybpc8bszg0akj514-librsvg-2.42.0-dev...
/nix/store/gkhfqwxi7v157rx73jglfcnxzanhwdk5-librsvg-2.42.0
```
