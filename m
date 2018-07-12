From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.12 -> 14.29.17
Date: Thu, 12 Jul 2018 19:45:52 +0000
Message-ID: <43429.c404628916@nixpkgs.nixlore.dev>
In-Reply-To: <43429@nixpkgs.nixlore.dev>
References: <43429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43429#issuecomment-404628916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43429&attempt_id=a5b6d852-037a-4401-9231-f041c0fafb3a)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17/share/jsmol/testsave.htm
  inflating: /nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17/share/jsmol/validation.htm
  inflating: /nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17/share/jsmol/vibrate.htm
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17/bin
patching script interpreter paths in /nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17
/nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/sva3k3xb9wz75j2pwxwbh3iazaaqkyl7-jmol-14.29.17
```
