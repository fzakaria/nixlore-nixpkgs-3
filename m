From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: init at 1.3.0
Date: Tue, 10 Apr 2018 07:19:41 +0000
Message-ID: <38658.c379999882@nixpkgs.nixlore.dev>
In-Reply-To: <38658@nixpkgs.nixlore.dev>
References: <38658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38658#issuecomment-379999882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38658&attempt_id=606dd38c-384c-47cf-83a3-c0367c9e2f3f)

Attempted: dnsdist

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dnsdist-1.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0
shrinking /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0/bin/dnsdist
gzipping man pages under /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0/lib  /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0/bin
patching script interpreter paths in /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0
checking for references to /build in /nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0...
/nix/store/znl8ygsil7hbk2w1xg01idi82vp18r05-dnsdist-1.3.0
```
