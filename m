From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverjpeg: 2.6.2 -> 2.6.3
Date: Thu, 20 Sep 2018 12:16:30 +0000
Message-ID: <46967.c423161233@nixpkgs.nixlore.dev>
In-Reply-To: <46967@nixpkgs.nixlore.dev>
References: <46967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46967#issuecomment-423161233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46967&attempt_id=579bfaa1-946b-4e92-b3c6-682a8e8a86a3)

Attempted: recoverjpeg

Partial log (click to expand)
```
shrinking /nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3/bin/recoverjpeg
shrinking /nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3/bin/recovermov
gzipping man pages under /nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3/bin
patching script interpreter paths in /nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3
/nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3/bin/sort-pictures: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3
/nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3/bin/remove-duplicates: interpreter directive changed from " /usr/bin/python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/9qfhal50kx764yvf4krxsd7z3fdia35p-recoverjpeg-2.6.3...
```
