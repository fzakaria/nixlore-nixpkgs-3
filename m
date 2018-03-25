From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: install docs to $out/share/doc
Date: Sun, 25 Mar 2018 14:38:09 +0000
Message-ID: <37767.c375975263@nixpkgs.nixlore.dev>
In-Reply-To: <37767@nixpkgs.nixlore.dev>
References: <37767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37767#issuecomment-375975263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37767&attempt_id=cb9908f1-6a51-464e-85bd-8e8e9c01ee90)

Attempted: fail2ban

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2
shrinking /nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/bin/fail2ban-python
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/lib  /nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/bin
patching script interpreter paths in /nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2
checking for references to /build in /nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2...
wrapping `/nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/bin/fail2ban-testcases'...
wrapping `/nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/bin/fail2ban-server'...
wrapping `/nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/bin/fail2ban-regex'...
wrapping `/nix/store/12rdvybq99jp32ai227d7lrq9fc2aylw-fail2ban-0.10.2/bin/fail2ban-client'...
```
