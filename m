From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.9.6 -> 0.9.7
Date: Tue, 03 Jul 2018 22:27:18 +0000
Message-ID: <42951.c402309919@nixpkgs.nixlore.dev>
In-Reply-To: <42951@nixpkgs.nixlore.dev>
References: <42951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42951#issuecomment-402309919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42951&attempt_id=214fe7a6-0253-41d3-b654-a0ec3af3a544)

Attempted: shaarli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yn3v3njj46hdg9k2maxgqqgfbrnjrw1f-shaarli-0.9.7
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yn3v3njj46hdg9k2maxgqqgfbrnjrw1f-shaarli-0.9.7
checking for references to /build in /nix/store/yn3v3njj46hdg9k2maxgqqgfbrnjrw1f-shaarli-0.9.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/1cara9mz5c6f6bxq1nndqx89pn5c7h30-shaarli-0.9.7-doc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1cara9mz5c6f6bxq1nndqx89pn5c7h30-shaarli-0.9.7-doc
checking for references to /build in /nix/store/1cara9mz5c6f6bxq1nndqx89pn5c7h30-shaarli-0.9.7-doc...
/nix/store/yn3v3njj46hdg9k2maxgqqgfbrnjrw1f-shaarli-0.9.7
```
