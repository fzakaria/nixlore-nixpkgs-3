From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegoptim: 1.4.5 -> 1.4.6
Date: Fri, 20 Apr 2018 12:01:31 +0000
Message-ID: <39229.c383074340@nixpkgs.nixlore.dev>
In-Reply-To: <39229@nixpkgs.nixlore.dev>
References: <39229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39229#issuecomment-383074340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39229&attempt_id=7b8dce48-6b5c-4fc2-831c-8dc678b0c31e)

Attempted: jpegoptim

Partial log (click to expand)
```
/nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c -m 755 jpegoptim /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6/bin/jpegoptim
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6
shrinking /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6/bin/jpegoptim
gzipping man pages under /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6/bin
patching script interpreter paths in /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6
checking for references to /build in /nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6...
/nix/store/wxsspg5wzfs7jfi5d4g98a7vn73zdr8k-jpegoptim-1.4.6
```
