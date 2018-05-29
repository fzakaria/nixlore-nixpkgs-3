From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.45 -> 5.46
Date: Tue, 29 May 2018 23:44:47 +0000
Message-ID: <41232.c392983358@nixpkgs.nixlore.dev>
In-Reply-To: <41232@nixpkgs.nixlore.dev>
References: <41232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41232#issuecomment-392983358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41232&attempt_id=e3493a8d-12b4-4c8d-a474-d1e469415acd)

Attempted: stunnel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46
shrinking /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46/lib/stunnel/libstunnel.so
shrinking /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46/bin/stunnel
gzipping man pages under /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46/lib  /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46/bin
patching script interpreter paths in /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46
checking for references to /build in /nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46...
/nix/store/8yy5aw34wqf1hvgc9gjxlvp9fqxjrpn8-stunnel-5.46
```
