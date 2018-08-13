From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.0 -> 0.5.1
Date: Mon, 13 Aug 2018 12:25:37 +0000
Message-ID: <44700.c412500597@nixpkgs.nixlore.dev>
In-Reply-To: <44700@nixpkgs.nixlore.dev>
References: <44700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44700#issuecomment-412500597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44700&attempt_id=cb6c2521-820e-47cb-9e25-24a9ccf0bbcf)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ns6v3wkahla57jk81fx5a48vnxsa9am7-skim-0.5.1/bin
patching script interpreter paths in /nix/store/ns6v3wkahla57jk81fx5a48vnxsa9am7-skim-0.5.1
/nix/store/ns6v3wkahla57jk81fx5a48vnxsa9am7-skim-0.5.1/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ns6v3wkahla57jk81fx5a48vnxsa9am7-skim-0.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/a9i64y17i4zxmmhjibfd3qq24s36pljp-skim-0.5.1-vim
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a9i64y17i4zxmmhjibfd3qq24s36pljp-skim-0.5.1-vim
checking for references to /build in /nix/store/a9i64y17i4zxmmhjibfd3qq24s36pljp-skim-0.5.1-vim...
/nix/store/ns6v3wkahla57jk81fx5a48vnxsa9am7-skim-0.5.1
```
