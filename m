From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] npth: 1.3 -> 1.5, enable tests, update license
Date: Thu, 25 Jan 2018 04:10:53 +0000
Message-ID: <34175.r91408639@nixpkgs.nixlore.dev>
In-Reply-To: <34175@nixpkgs.nixlore.dev>
References: <34175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34175#pullrequestreview-91408639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
make[1]: Leaving directory '/build/npth-1.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5
shrinking /nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5/lib/libnpth.so.0.1.1
strip is /nix/store/7hccxazjhqkjicq37ijqp6vvwq6isdhy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5/lib  /nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5/bin
patching script interpreter paths in /nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5
/nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5/bin/npth-config: interpreter directive changed from "/bin/sh" to "/nix/store/gajf8p4sxngd1j0mbkkprfw2b5s6qs1y-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5...
/nix/store/1i1cp14pg5x1gk51sp7imljcpmh3fbrs-npth-1.5
```
