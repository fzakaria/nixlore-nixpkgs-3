From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add some substitutions for the ip calls in ManagedRoutes. Fixes #45022
Date: Tue, 21 Aug 2018 12:27:19 +0000
Message-ID: <45391.c414656215@nixpkgs.nixlore.dev>
In-Reply-To: <45391@nixpkgs.nixlore.dev>
References: <45391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45391#issuecomment-414656215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45391&attempt_id=98c34db4-8b90-4bb9-88d7-f8079111ad64)

Attempted: zerotierone

Partial log (click to expand)
```
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdzyd6slcwy3i98zmpjaz7z5kk2lr6kg-zerotierone-1.2.12/bin
patching script interpreter paths in /nix/store/sdzyd6slcwy3i98zmpjaz7z5kk2lr6kg-zerotierone-1.2.12
checking for references to /build in /nix/store/sdzyd6slcwy3i98zmpjaz7z5kk2lr6kg-zerotierone-1.2.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/j0nxgrf6xpza6acqn0pwwrl9hjihc325-zerotierone-1.2.12-man
gzipping man pages under /nix/store/j0nxgrf6xpza6acqn0pwwrl9hjihc325-zerotierone-1.2.12-man/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j0nxgrf6xpza6acqn0pwwrl9hjihc325-zerotierone-1.2.12-man
checking for references to /build in /nix/store/j0nxgrf6xpza6acqn0pwwrl9hjihc325-zerotierone-1.2.12-man...
/nix/store/sdzyd6slcwy3i98zmpjaz7z5kk2lr6kg-zerotierone-1.2.12
```
