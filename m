From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:47:13 +0000
Message-ID: <35482.c387315452@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387315452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=40886766-2340-49f7-b7ab-787d217fb736)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f9gfd1pv384q9qbx3mnh9jgl7iybh976-rrootage-0.23a
shrinking /nix/store/f9gfd1pv384q9qbx3mnh9jgl7iybh976-rrootage-0.23a/bin/rrootage
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9gfd1pv384q9qbx3mnh9jgl7iybh976-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/f9gfd1pv384q9qbx3mnh9jgl7iybh976-rrootage-0.23a
checking for references to /build in /nix/store/f9gfd1pv384q9qbx3mnh9jgl7iybh976-rrootage-0.23a...
/nix/store/vsfpknvyvikb4ipmg4qb9766xhjlshdk-bulletml-0.0.6
/nix/store/f9gfd1pv384q9qbx3mnh9jgl7iybh976-rrootage-0.23a
```
