From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] db dependees: fix regression from introducing multiple outputs
Date: Tue, 22 May 2018 01:43:17 +0000
Message-ID: <40906.c390836205@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906#issuecomment-390836205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40906&attempt_id=2b0de3b9-fdd4-46c4-93c7-d29429130f2f)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dcxnk9jqy0h3h8rwa586dy334h7pf4z1-apache-httpd-2.4.33-man
gzipping man pages under /nix/store/dcxnk9jqy0h3h8rwa586dy334h7pf4z1-apache-httpd-2.4.33-man/share/man/
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dcxnk9jqy0h3h8rwa586dy334h7pf4z1-apache-httpd-2.4.33-man
checking for references to /build in /nix/store/dcxnk9jqy0h3h8rwa586dy334h7pf4z1-apache-httpd-2.4.33-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/1xmld3a2rg6d1d1fxlmy3cajshq70kgy-apache-httpd-2.4.33-doc
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1xmld3a2rg6d1d1fxlmy3cajshq70kgy-apache-httpd-2.4.33-doc
checking for references to /build in /nix/store/1xmld3a2rg6d1d1fxlmy3cajshq70kgy-apache-httpd-2.4.33-doc...
/nix/store/5wvmnkkknjv5bnglx4wr1z6cibzxmv7n-apache-httpd-2.4.33
```
