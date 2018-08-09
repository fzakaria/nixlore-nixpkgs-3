From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 2.1.1 -> 2.5.0
Date: Thu, 09 Aug 2018 06:32:50 +0000
Message-ID: <44697.c411652002@nixpkgs.nixlore.dev>
In-Reply-To: <44697@nixpkgs.nixlore.dev>
References: <44697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44697#issuecomment-411652002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44697&attempt_id=bafe51a4-bc81-4655-a495-78c5c7d44953)

Attempted: kbfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin
shrinking /nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin/bin/kbfsfuse
shrinking /nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin/bin/git-remote-keybase
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin/bin
patching script interpreter paths in /nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin
checking for references to /build in /nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/b2jngwnzawhkm030addjygwsgxvq6fsg-kbfs-2.5.0-bin
```
