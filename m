From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitRemoteGcrypt: 1.0.0 -> 1.0.3
Date: Thu, 22 Mar 2018 18:53:32 +0000
Message-ID: <37646.c375419385@nixpkgs.nixlore.dev>
In-Reply-To: <37646@nixpkgs.nixlore.dev>
References: <37646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37646#issuecomment-375419385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37646&attempt_id=68b832e1-166c-4835-9dae-87815c09d1a0)

Attempted: gitAndTools.gitRemoteGcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y4rmp0i9bslzh2izpjhl9glklwhd9ypn-git-remote-gcrypt-1.0.3/bin
patching script interpreter paths in /nix/store/y4rmp0i9bslzh2izpjhl9glklwhd9ypn-git-remote-gcrypt-1.0.3
/nix/store/y4rmp0i9bslzh2izpjhl9glklwhd9ypn-git-remote-gcrypt-1.0.3/bin/.git-remote-gcrypt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-git-remote-gcrypt-1.0.3.drv-0 in /nix/store/y4rmp0i9bslzh2izpjhl9glklwhd9ypn-git-remote-gcrypt-1.0.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/y53i9y6lz8n342vwbhrh8h4y5l12q0k3-git-remote-gcrypt-1.0.3-man
gzipping man pages under /nix/store/y53i9y6lz8n342vwbhrh8h4y5l12q0k3-git-remote-gcrypt-1.0.3-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/y53i9y6lz8n342vwbhrh8h4y5l12q0k3-git-remote-gcrypt-1.0.3-man
checking for references to /tmp/nix-build-git-remote-gcrypt-1.0.3.drv-0 in /nix/store/y53i9y6lz8n342vwbhrh8h4y5l12q0k3-git-remote-gcrypt-1.0.3-man...
/nix/store/y4rmp0i9bslzh2izpjhl9glklwhd9ypn-git-remote-gcrypt-1.0.3
```
