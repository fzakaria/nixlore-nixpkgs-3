From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Wed, 06 Jun 2018 14:54:02 +0000
Message-ID: <41550.c395097923@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-395097923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=666211b1-520b-4654-b624-15d325a46da2)

Attempted: libedit

Partial log (click to expand)
```
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4zyikdl30cx0phyw87ca7aal7k6nxir-libedit-20180525-3.1/lib
patching script interpreter paths in /nix/store/y4zyikdl30cx0phyw87ca7aal7k6nxir-libedit-20180525-3.1
checking for references to /build in /nix/store/y4zyikdl30cx0phyw87ca7aal7k6nxir-libedit-20180525-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/wxm5m3l0dmzam82vggv42agl8ww7q4bs-libedit-20180525-3.1-dev
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxm5m3l0dmzam82vggv42agl8ww7q4bs-libedit-20180525-3.1-dev/lib
patching script interpreter paths in /nix/store/wxm5m3l0dmzam82vggv42agl8ww7q4bs-libedit-20180525-3.1-dev
checking for references to /build in /nix/store/wxm5m3l0dmzam82vggv42agl8ww7q4bs-libedit-20180525-3.1-dev...
/nix/store/y4zyikdl30cx0phyw87ca7aal7k6nxir-libedit-20180525-3.1
```
