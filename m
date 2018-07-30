From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 19:35:29 +0000
Message-ID: <42940.c408983796@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-408983796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=b4fb5c8d-f0c2-4474-8caf-a17be0271d06)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yl7fk2ca139a203v9lpqs1yi1w814zcj-xapian-1.4.7-man
gzipping man pages under /nix/store/yl7fk2ca139a203v9lpqs1yi1w814zcj-xapian-1.4.7-man/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yl7fk2ca139a203v9lpqs1yi1w814zcj-xapian-1.4.7-man
checking for references to /build in /nix/store/yl7fk2ca139a203v9lpqs1yi1w814zcj-xapian-1.4.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vbn800w78aayk6ca44hy7j82vaf0nd9z-xapian-1.4.7-doc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vbn800w78aayk6ca44hy7j82vaf0nd9z-xapian-1.4.7-doc
checking for references to /build in /nix/store/vbn800w78aayk6ca44hy7j82vaf0nd9z-xapian-1.4.7-doc...
/nix/store/jsiqfk13s1pnhxg585nymjm7cc642i67-xapian-1.4.7
```
