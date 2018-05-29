From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: do not contaminate dependent libtool-based projects with sqlite dependencies
Date: Tue, 29 May 2018 15:17:53 +0000
Message-ID: <41211.c392815967@nixpkgs.nixlore.dev>
In-Reply-To: <41211@nixpkgs.nixlore.dev>
References: <41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41211#issuecomment-392815967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41211&attempt_id=280cb2fb-6ade-4981-8613-f2aeb6fad459)

Attempted: sqlite

Partial log (click to expand)
```
checking for references to /build in /nix/store/a1lnf7wwpa1i464adzkvw4gfsamh6wdd-sqlite-3.23.1-dev...
separating debug info from /nix/store/n7mq8y2zafbn9drs0zbk19ws7kzl1wyq-sqlite-3.23.1/lib/libsqlite3.so.0.8.6 (build ID bf8c7a907aa9579872f98a037b67ff173bd093a0)
shrinking RPATHs of ELF executables and libraries in /nix/store/n7mq8y2zafbn9drs0zbk19ws7kzl1wyq-sqlite-3.23.1
shrinking /nix/store/n7mq8y2zafbn9drs0zbk19ws7kzl1wyq-sqlite-3.23.1/lib/libsqlite3.so.0.8.6
patching script interpreter paths in /nix/store/n7mq8y2zafbn9drs0zbk19ws7kzl1wyq-sqlite-3.23.1
checking for references to /build in /nix/store/n7mq8y2zafbn9drs0zbk19ws7kzl1wyq-sqlite-3.23.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/aii7cd7gy72g9pql8y004mcfz2xqlk36-sqlite-3.23.1-debug
patching script interpreter paths in /nix/store/aii7cd7gy72g9pql8y004mcfz2xqlk36-sqlite-3.23.1-debug
checking for references to /build in /nix/store/aii7cd7gy72g9pql8y004mcfz2xqlk36-sqlite-3.23.1-debug...
/nix/store/8ivdv3j6kfjy3ql9aw9fpbmg88v3z36l-sqlite-3.23.1-bin
```
