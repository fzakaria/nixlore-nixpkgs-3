From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lastpass-cli: 1.2.2 -> 1.3.1 (18.03)
Date: Thu, 21 Jun 2018 09:20:15 +0000
Message-ID: <42316.c399035204@nixpkgs.nixlore.dev>
In-Reply-To: <42316@nixpkgs.nixlore.dev>
References: <42316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42316#issuecomment-399035204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42316&attempt_id=fac13c38-4ad8-4524-8c95-5c98bf65e3d6)

Attempted: lastpass-cli

Partial log (click to expand)
```
[100%] Built target install-doc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1
shrinking /nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1/bin/lpass
gzipping man pages under /nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1/bin
patching script interpreter paths in /nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1
checking for references to /build in /nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1...
/nix/store/hh5rxfz13lhkf55pirzp1z0zymdhph9p-lastpass-cli-1.3.1
```
