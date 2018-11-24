From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 00:27:00 +0000
Message-ID: <50976.c441332668@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441332668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=1830de47-8df5-47d3-b223-93c97d640f0d)

Attempted: slang

Partial log (click to expand)
```
checking for references to /build in /nix/store/7bmrss337sq9grcs1y9drhqvkxkg2qny-slang-2.3.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/pn62wzbfb7jxhdx76swxb8fd3r0q08mw-slang-2.3.2-man
gzipping man pages under /nix/store/pn62wzbfb7jxhdx76swxb8fd3r0q08mw-slang-2.3.2-man/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pn62wzbfb7jxhdx76swxb8fd3r0q08mw-slang-2.3.2-man
checking for references to /build in /nix/store/pn62wzbfb7jxhdx76swxb8fd3r0q08mw-slang-2.3.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/sgs8rgklimblamqcwvs4zycrxps81qmy-slang-2.3.2-doc
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sgs8rgklimblamqcwvs4zycrxps81qmy-slang-2.3.2-doc
checking for references to /build in /nix/store/sgs8rgklimblamqcwvs4zycrxps81qmy-slang-2.3.2-doc...
```
