From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] casync: init at 2-152-ge4a3c5e
Date: Mon, 25 Jun 2018 01:37:31 +0000
Message-ID: <42541.c399807129@nixpkgs.nixlore.dev>
In-Reply-To: <42541@nixpkgs.nixlore.dev>
References: <42541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42541#issuecomment-399807129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42541&attempt_id=8f1fe5c0-4506-452b-b356-0aff4df614b5)

Attempted: casync

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e
shrinking /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e/lib/casync/protocols/casync-http
shrinking /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e/bin/casync
gzipping man pages under /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e/lib  /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e/bin
patching script interpreter paths in /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e
checking for references to /build in /nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e...
/nix/store/lg3vk14pk7kwcw44qfz09xb9lkarq3jd-casync-2-152-ge4a3c5e
```
