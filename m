From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmpack: fix darwin build
Date: Mon, 20 Nov 2017 22:48:24 +0000
Message-ID: <31759.r77949209@nixpkgs.nixlore.dev>
In-Reply-To: <31759@nixpkgs.nixlore.dev>
References: <31759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31759#pullrequestreview-77949209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
install -Dm755 mpack.so "$out/lib/lua/5.2/mpack.so"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/85n2f4m9c9hyijw21x2k9njhg610dsgj-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99
shrinking /nix/store/85n2f4m9c9hyijw21x2k9njhg610dsgj-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99/lib/lua/5.2/mpack.so
stripping (with flags -S) in /nix/store/85n2f4m9c9hyijw21x2k9njhg610dsgj-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99/lib 
patching script interpreter paths in /nix/store/85n2f4m9c9hyijw21x2k9njhg610dsgj-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99
checking for references to /tmp/nix-build-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99.drv-0 in /nix/store/85n2f4m9c9hyijw21x2k9njhg610dsgj-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99...
warning: SQLite database is busy
/nix/store/hf7smfj41jjb0sbzvp7ryjc0avw8dmas-libmpack-1.0.5
/nix/store/85n2f4m9c9hyijw21x2k9njhg610dsgj-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99
```
