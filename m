From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix darwin build
Date: Mon, 09 Jul 2018 22:12:58 +0000
Message-ID: <42894.c403637042@nixpkgs.nixlore.dev>
In-Reply-To: <42894@nixpkgs.nixlore.dev>
References: <42894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42894#issuecomment-403637042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42894&attempt_id=ddd338df-1481-4f93-894d-c164913afbc0)

Attempted: python37

Partial log (click to expand)
```
/nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/lib/python3.7/test/test_support.py
post-installation fixup
gzipping man pages under /nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/lib  /nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/bin
patching script interpreter paths in /nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0
/nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/lib/python3.7/config-3.7m-darwin/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/lib/python3.7/config-3.7m-darwin/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/l72bi3pc8zj04gdavqz1dgg4khafppv2-python3-3.7.0
```
