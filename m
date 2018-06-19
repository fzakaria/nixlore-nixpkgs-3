From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.1 -> 3.11.2
Date: Tue, 19 Jun 2018 20:58:06 +0000
Message-ID: <42273.c398543391@nixpkgs.nixlore.dev>
In-Reply-To: <42273@nixpkgs.nixlore.dev>
References: <42273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42273#issuecomment-398543391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42273&attempt_id=c6896038-6dd2-4a64-9fc8-50e2ba9a2a79)

Attempted: facter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2
shrinking /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2/lib/libfacter.so.3.11.2
shrinking /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2/bin/facter
gzipping man pages under /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2/lib  /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2/bin
patching script interpreter paths in /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2
checking for references to /build in /nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2...
/nix/store/43wfvrm16zbavj23qayzi4606j7wh9nn-facter-3.11.2
```
