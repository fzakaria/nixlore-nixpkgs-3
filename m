From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockhash: init at 0.3
Date: Sat, 19 May 2018 21:28:50 +0000
Message-ID: <40737.c390433852@nixpkgs.nixlore.dev>
In-Reply-To: <40737@nixpkgs.nixlore.dev>
References: <40737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40737#issuecomment-390433852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40737&attempt_id=b6b485fa-1b80-4823-b51b-329ec47fc3ef)

Attempted: blockhash

Partial log (click to expand)
```
Waf: Leaving directory `/build/source/build'
'install' finished successfully (0.006s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/idn6jj954pl7mj0bha88v6nb1fc9sl6a-blockhash-0.3
shrinking /nix/store/idn6jj954pl7mj0bha88v6nb1fc9sl6a-blockhash-0.3/bin/blockhash
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/idn6jj954pl7mj0bha88v6nb1fc9sl6a-blockhash-0.3/bin
patching script interpreter paths in /nix/store/idn6jj954pl7mj0bha88v6nb1fc9sl6a-blockhash-0.3
checking for references to /build in /nix/store/idn6jj954pl7mj0bha88v6nb1fc9sl6a-blockhash-0.3...
/nix/store/idn6jj954pl7mj0bha88v6nb1fc9sl6a-blockhash-0.3
```
