From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.23 -> 0.4.24
Date: Sun, 10 Jun 2018 08:37:08 +0000
Message-ID: <41631.c396031727@nixpkgs.nixlore.dev>
In-Reply-To: <41631@nixpkgs.nixlore.dev>
References: <41631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41631#issuecomment-396031727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41631&attempt_id=70e190d8-ea08-4b65-b153-727b24f6e1e1)

Attempted: solc

Partial log (click to expand)
```
-- Installing: /nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24/bin/solc
-- Installing: /nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24/lib/liblll.dylib
-- Installing: /nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24/bin/lllc
/nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24/lib  /nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24/bin
patching script interpreter paths in /nix/store/l36h0kz273psr82qhblqdr279p1q8q94-solc-0.4.24
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rq6dfjzdlznmcz8wcgmidlv3l5w3h4z3-solc-0.4.24-dev
```
