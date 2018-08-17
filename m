From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: 1.7.2 -> 1.7.3
Date: Fri, 17 Aug 2018 10:16:31 +0000
Message-ID: <45231.c413822222@nixpkgs.nixlore.dev>
In-Reply-To: <45231@nixpkgs.nixlore.dev>
References: <45231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45231#issuecomment-413822222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45231&attempt_id=077d89d2-3c27-4c0b-b268-b4664298766c)

Attempted: ghostwriter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3
shrinking /nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3/bin/ghostwriter
gzipping man pages under /nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3/bin
patching script interpreter paths in /nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3
checking for references to /build in /nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/mvg37aypikyacwrs3n166msmrfwga2s9-ghostwriter-1.7.3
```
