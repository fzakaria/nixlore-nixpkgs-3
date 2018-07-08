From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 21:57:14 +0000
Message-ID: <43233.c403320295@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-403320295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43233&attempt_id=5cad28bd-e758-478f-8b65-770321cf0edd)

Attempted: samba4

Partial log (click to expand)
```
/nix/store/pqcxjnqhg4gqsbv3pm7clq54ahz08w4x-samba-4.7.6/bin/pidl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/206145946rz9hjqyvldq5ka927d4934s-perl-5.24.3/bin/perl"
/nix/store/pqcxjnqhg4gqsbv3pm7clq54ahz08w4x-samba-4.7.6/bin/smbtar: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
moving /nix/store/pqcxjnqhg4gqsbv3pm7clq54ahz08w4x-samba-4.7.6/sbin/* to /nix/store/pqcxjnqhg4gqsbv3pm7clq54ahz08w4x-samba-4.7.6/bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0l9d4yzidj2wvj7iipyvalxf3iplr5qp-samba-4.7.6-dev/lib
patching script interpreter paths in /nix/store/0l9d4yzidj2wvj7iipyvalxf3iplr5qp-samba-4.7.6-dev
gzipping man pages under /nix/store/i76lbanwfwcw1gjs8cxhz1w2dhfnqn48-samba-4.7.6-man/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/i76lbanwfwcw1gjs8cxhz1w2dhfnqn48-samba-4.7.6-man
/nix/store/pqcxjnqhg4gqsbv3pm7clq54ahz08w4x-samba-4.7.6
```
