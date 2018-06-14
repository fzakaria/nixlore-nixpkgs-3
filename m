From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grantlee: 0.4.0 -> 0.5.1
Date: Thu, 14 Jun 2018 14:27:22 +0000
Message-ID: <42012.c397315629@nixpkgs.nixlore.dev>
In-Reply-To: <42012@nixpkgs.nixlore.dev>
References: <42012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42012#issuecomment-397315629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42012&attempt_id=100aba92-ef6e-4420-8bd2-09c872bcd774)

Attempted: grantlee

Partial log (click to expand)
```
shrinking /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1/lib/grantlee/0.5/grantlee_defaultfilters.so
shrinking /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1/lib/grantlee/0.5/grantlee_defaulttags.so
shrinking /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1/lib/grantlee/0.5/grantlee_i18ntags.so
shrinking /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1/lib/libgrantlee_core.so.0.5.1
shrinking /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1/lib/libgrantlee_gui.so.0.5.1
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1/lib
patching script interpreter paths in /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1
checking for references to /build in /nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1...
/nix/store/6g40ly4agw1h9kvb3cl6yf0g3swi95fc-grantlee-0.5.1
```
