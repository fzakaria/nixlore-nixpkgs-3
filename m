From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various security issues
Date: Fri, 26 Oct 2018 13:28:51 +0000
Message-ID: <49150.c433407560@nixpkgs.nixlore.dev>
In-Reply-To: <49150@nixpkgs.nixlore.dev>
References: <49150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49150#issuecomment-433407560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49150&attempt_id=61bc74fe-5bcc-4e71-8f65-d2a87f27cdd2)

Attempted: sddm, taglib, yara

The following builds were skipped because they don't evaluate on x86_64-linux: batik, kiwix

Partial log (click to expand)
```
shrinking /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1/bin/yara
shrinking /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1/lib/libyara.so.3.8.1
gzipping man pages under /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1/lib  /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1/bin
patching script interpreter paths in /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1
checking for references to /build in /nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1...
/nix/store/k0q25mfpd8kqn9mdanb48wg667k264d6-sddm-0.18.0
/nix/store/5lp8y3135jy4fm80897r9faiy5bqcml0-taglib-1.11.1
/nix/store/5hf502dvxv04z8lnlzbqr616vy4p5hm6-yara-3.8.1
```
