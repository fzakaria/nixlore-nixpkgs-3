From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.4 -> 1.10.5
Date: Sun, 24 Jun 2018 06:39:13 +0000
Message-ID: <42498.c399733573@nixpkgs.nixlore.dev>
In-Reply-To: <42498@nixpkgs.nixlore.dev>
References: <42498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42498#issuecomment-399733573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42498&attempt_id=28c118ea-0415-48f1-880d-10d9c49bcf61)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cnlwqwban1ja12ydvl1h4qbhazlpzvid-kubernetes-1.10.5-man
checking for references to /build in /nix/store/cnlwqwban1ja12ydvl1h4qbhazlpzvid-kubernetes-1.10.5-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/a4iljhgzqhybl085xiykpd7rx38lkm1w-kubernetes-1.10.5-pause
shrinking /nix/store/a4iljhgzqhybl085xiykpd7rx38lkm1w-kubernetes-1.10.5-pause/bin/pause
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4iljhgzqhybl085xiykpd7rx38lkm1w-kubernetes-1.10.5-pause/bin
patching script interpreter paths in /nix/store/a4iljhgzqhybl085xiykpd7rx38lkm1w-kubernetes-1.10.5-pause
checking for references to /build in /nix/store/a4iljhgzqhybl085xiykpd7rx38lkm1w-kubernetes-1.10.5-pause...
/nix/store/qqyk09zn0l6fri7b9nfimriv62paczvk-kubernetes-1.10.5
```
