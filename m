From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.10.2 -> 0.10.3.1
Date: Wed, 11 Apr 2018 07:48:36 +0000
Message-ID: <38734.c380360463@nixpkgs.nixlore.dev>
In-Reply-To: <38734@nixpkgs.nixlore.dev>
References: <38734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38734#issuecomment-380360463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38734&attempt_id=da4b14a5-3ad7-4967-9561-f5f45b9cc66e)

Attempted: fail2ban

Partial log (click to expand)
```
shrinking /nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/bin/fail2ban-python
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/lib  /nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/bin
patching script interpreter paths in /nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1
checking for references to /build in /nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1...
wrapping `/nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/bin/fail2ban-client'...
wrapping `/nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/bin/fail2ban-regex'...
wrapping `/nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/bin/fail2ban-server'...
wrapping `/nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1/bin/fail2ban-testcases'...
/nix/store/48zjdj7sr2x5k52dl7158qrc7bfckk62-fail2ban-0.10.3.1
```
