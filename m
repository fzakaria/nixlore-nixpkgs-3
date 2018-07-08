From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.1 -> 0.42.2
Date: Sun, 08 Jul 2018 22:57:24 +0000
Message-ID: <42991.c403323845@nixpkgs.nixlore.dev>
In-Reply-To: <42991@nixpkgs.nixlore.dev>
References: <42991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42991#issuecomment-403323845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42991&attempt_id=8113e9d8-46de-4f70-9746-fb8f5a1409ee)

Attempted: syslogng

Partial log (click to expand)
```
  CC       lib/parser/lib_libsyslog_ng_la-parser-expr-parser.lo
  CC       lib/parser/lib_libsyslog_ng_la-parser-expr-grammar.lo
  CC       lib/rewrite/lib_libsyslog_ng_la-rewrite-expr.lo
  CC       lib/rewrite/lib_libsyslog_ng_la-rewrite-set-tag.lo
  CC       lib/rewrite/lib_libsyslog_ng_la-rewrite-set.lo
  CC       lib/rewrite/lib_libsyslog_ng_la-rewrite-unset.lo
  CC       lib/rewrite/lib_libsyslog_ng_la-rewrite-subst.lo
  CC       lib/rewrite/lib_libsyslog_ng_la-rewrite-expr-parser.lo
building of '/nix/store/cxfjkvmzgmp3wnifmnzzqyd4v2s1a1na-syslog-ng-3.16.1.drv' timed out after 3600 seconds
error: build of '/nix/store/cxfjkvmzgmp3wnifmnzzqyd4v2s1a1na-syslog-ng-3.16.1.drv' failed
```
