From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.11 -> 2.4.13
Date: Fri, 13 Jul 2018 10:03:29 +0000
Message-ID: <43471.c404788232@nixpkgs.nixlore.dev>
In-Reply-To: <43471@nixpkgs.nixlore.dev>
References: <43471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43471#issuecomment-404788232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43471&attempt_id=61eb65c8-0c25-4c8d-b814-e05faa673ceb)

Attempted: igv

Partial log (click to expand)
```
'igv.jar' -> '/nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13/share/igv.jar'
'igv.sh' -> '/nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13/share/igv.sh'
'log4j-core-2.11.0.jar' -> '/nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13/share/log4j-core-2.11.0.jar'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13/bin
patching script interpreter paths in /nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13
/nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/92xx6sw326y5rfv4scql4kcprgyvpm5b-igv-2.4.13
```
