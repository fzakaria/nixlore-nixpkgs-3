From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.4.6 -> 3.5.0
Date: Sat, 09 Jun 2018 22:09:02 +0000
Message-ID: <41746.c396002118@nixpkgs.nixlore.dev>
In-Reply-To: <41746@nixpkgs.nixlore.dev>
References: <41746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41746#issuecomment-396002118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41746&attempt_id=6869a776-1bd2-4dfc-9443-73a9e5f8cdce)

Attempted: antibody

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwli44scy216w37p9d77xpyvxyx2s6y9-antibody-3.5.0-bin/bin
patching script interpreter paths in /nix/store/wwli44scy216w37p9d77xpyvxyx2s6y9-antibody-3.5.0-bin
checking for references to /build in /nix/store/wwli44scy216w37p9d77xpyvxyx2s6y9-antibody-3.5.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/vqml69parbdwqqprmapwjgzzlkppbs8a-antibody-3.5.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vqml69parbdwqqprmapwjgzzlkppbs8a-antibody-3.5.0
/nix/store/vqml69parbdwqqprmapwjgzzlkppbs8a-antibody-3.5.0/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vqml69parbdwqqprmapwjgzzlkppbs8a-antibody-3.5.0...
/nix/store/wwli44scy216w37p9d77xpyvxyx2s6y9-antibody-3.5.0-bin
```
