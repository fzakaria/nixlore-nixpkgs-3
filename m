From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 19:17:49 +0000
Message-ID: <42940.c408978967@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-408978967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=3a3eee42-b043-4bf2-9971-b6585343b1b5)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/md4lm24cp52f23694zxsb2zfxlfy49i3-xapian-1.4.7-man
gzipping man pages under /nix/store/md4lm24cp52f23694zxsb2zfxlfy49i3-xapian-1.4.7-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/md4lm24cp52f23694zxsb2zfxlfy49i3-xapian-1.4.7-man
checking for references to /build in /nix/store/md4lm24cp52f23694zxsb2zfxlfy49i3-xapian-1.4.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/w7bixj379xjipa0jy79hqa454q94k3x6-xapian-1.4.7-doc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w7bixj379xjipa0jy79hqa454q94k3x6-xapian-1.4.7-doc
checking for references to /build in /nix/store/w7bixj379xjipa0jy79hqa454q94k3x6-xapian-1.4.7-doc...
/nix/store/swrk9g7rsmf4qrn6kam5a4zbl6bxkdmh-xapian-1.4.7
```
