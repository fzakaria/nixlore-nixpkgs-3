From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: default to subversion_1_10
Date: Thu, 09 Aug 2018 03:09:47 +0000
Message-ID: <44800.c411622366@nixpkgs.nixlore.dev>
In-Reply-To: <44800@nixpkgs.nixlore.dev>
References: <44800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44800#issuecomment-411622366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44800&attempt_id=4f3695f8-f6fe-4f27-8a42-c5654259242c)

Attempted: subversion

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/898y0xdc3jk8x6xp0g61f1040yxb6h4q-subversion-1.10.2-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/898y0xdc3jk8x6xp0g61f1040yxb6h4q-subversion-1.10.2-dev
checking for references to /build in /nix/store/898y0xdc3jk8x6xp0g61f1040yxb6h4q-subversion-1.10.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/3ma0idxbv746wysyx9fzkzps4y43vgx7-subversion-1.10.2-man
gzipping man pages under /nix/store/3ma0idxbv746wysyx9fzkzps4y43vgx7-subversion-1.10.2-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3ma0idxbv746wysyx9fzkzps4y43vgx7-subversion-1.10.2-man
checking for references to /build in /nix/store/3ma0idxbv746wysyx9fzkzps4y43vgx7-subversion-1.10.2-man...
/nix/store/9szbbcr0f6a6hman3dgvfrc89pivzhq2-subversion-1.10.2
```
