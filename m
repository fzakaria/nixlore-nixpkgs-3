From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Tue, 03 Jul 2018 21:00:12 +0000
Message-ID: <42940.c402290378@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-402290378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=1935cb9f-95e4-4d60-8944-62dd38db8f7d)

Attempted: xapian

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2ah2jigxfw5bi53xa0i8f4nvz1vzncj-xapian-1.4.6/lib  /nix/store/w2ah2jigxfw5bi53xa0i8f4nvz1vzncj-xapian-1.4.6/bin
patching script interpreter paths in /nix/store/w2ah2jigxfw5bi53xa0i8f4nvz1vzncj-xapian-1.4.6
/nix/store/w2ah2jigxfw5bi53xa0i8f4nvz1vzncj-xapian-1.4.6/bin/xapian-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/jddhj2j74vbsbfw5did5rc8g00cv9p11-xapian-1.4.6-man/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jddhj2j74vbsbfw5did5rc8g00cv9p11-xapian-1.4.6-man
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rz7gb6wzwr8dmkqfszwdh6ykcb8jn2kf-xapian-1.4.6-doc
/nix/store/w2ah2jigxfw5bi53xa0i8f4nvz1vzncj-xapian-1.4.6
```
