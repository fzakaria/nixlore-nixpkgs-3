From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.27 -> 2.27.1
Date: Sun, 22 Jul 2018 01:44:21 +0000
Message-ID: <43942.c406835068@nixpkgs.nixlore.dev>
In-Reply-To: <43942@nixpkgs.nixlore.dev>
References: <43942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43942#issuecomment-406835068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43942&attempt_id=40a53d14-8ba8-4014-b2af-c8a5f7c6b1c2)

Attempted: feh

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/00k29npkif26jxw2jbipiiyjvgjzi8zh-feh-2.27.1-man
gzipping man pages under /nix/store/00k29npkif26jxw2jbipiiyjvgjzi8zh-feh-2.27.1-man/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/00k29npkif26jxw2jbipiiyjvgjzi8zh-feh-2.27.1-man
checking for references to /build in /nix/store/00k29npkif26jxw2jbipiiyjvgjzi8zh-feh-2.27.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/a1yqkhrl2paiz5ax9v8n6qck2j9dj2l6-feh-2.27.1-doc
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a1yqkhrl2paiz5ax9v8n6qck2j9dj2l6-feh-2.27.1-doc
checking for references to /build in /nix/store/a1yqkhrl2paiz5ax9v8n6qck2j9dj2l6-feh-2.27.1-doc...
/nix/store/74igvp0q6msijsv3812labp51z7a87jn-feh-2.27.1
```
