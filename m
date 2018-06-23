From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Sat, 23 Jun 2018 17:41:11 +0000
Message-ID: <42439.c399696170@nixpkgs.nixlore.dev>
In-Reply-To: <42439@nixpkgs.nixlore.dev>
References: <42439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42439#issuecomment-399696170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42439&attempt_id=53566fde-0ee5-4b84-8eee-325c4109f262)

Attempted: xmlsec

Partial log (click to expand)
```
Patching '/nix/store/whq3f72zpmcfzzjia01ha4indv39k623-xmlsec-1.2.26-dev/lib/pkgconfig/xmlsec1.pc' includedir to output /nix/store/whq3f72zpmcfzzjia01ha4indv39k623-xmlsec-1.2.26-dev
gzipping man pages under /nix/store/l4c4nqlmd8l6vszq93a34sk3micp13s5-xmlsec-1.2.26/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4c4nqlmd8l6vszq93a34sk3micp13s5-xmlsec-1.2.26/lib  /nix/store/l4c4nqlmd8l6vszq93a34sk3micp13s5-xmlsec-1.2.26/bin
patching script interpreter paths in /nix/store/l4c4nqlmd8l6vszq93a34sk3micp13s5-xmlsec-1.2.26
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/whq3f72zpmcfzzjia01ha4indv39k623-xmlsec-1.2.26-dev/lib  /nix/store/whq3f72zpmcfzzjia01ha4indv39k623-xmlsec-1.2.26-dev/bin
patching script interpreter paths in /nix/store/whq3f72zpmcfzzjia01ha4indv39k623-xmlsec-1.2.26-dev
/nix/store/whq3f72zpmcfzzjia01ha4indv39k623-xmlsec-1.2.26-dev/bin/xmlsec1-config: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/l4c4nqlmd8l6vszq93a34sk3micp13s5-xmlsec-1.2.26
```
