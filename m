From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.8.2 -> 1.8.4
Date: Tue, 20 Mar 2018 08:28:35 +0000
Message-ID: <37418.c374513808@nixpkgs.nixlore.dev>
In-Reply-To: <37418@nixpkgs.nixlore.dev>
References: <37418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37418#issuecomment-374513808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37418&attempt_id=aa0913d5-0eb8-4b5a-a84c-fc727052da4b)

Attempted: electron

Partial log (click to expand)
```

shrinking RPATHs of ELF executables and libraries in /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4
shrinking /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4/lib/electron/libffmpeg.so
shrinking /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4/lib/electron/electron
shrinking /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4/lib/electron/libnode.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4/lib  /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4/bin
patching script interpreter paths in /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4
checking for references to /tmp/nix-build-electron-1.8.4.drv-0 in /nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4...
/nix/store/pr2apc18sf68fvrz95bmnid0m9jw19ky-electron-1.8.4
```
