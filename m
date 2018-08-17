From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: 4.2.8p11 -> 4.2.8p12
Date: Fri, 17 Aug 2018 04:15:27 +0000
Message-ID: <45180.c413752776@nixpkgs.nixlore.dev>
In-Reply-To: <45180@nixpkgs.nixlore.dev>
References: <45180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45180#issuecomment-413752776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45180&attempt_id=93831133-8e75-41e2-a303-474d7cc4ccd0)

Attempted: ntp

Partial log (click to expand)
```
shrinking /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/bin/sntp
shrinking /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/bin/ntpdate
shrinking /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/bin/ntpdc
shrinking /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/bin/ntp-keygen
gzipping man pages under /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/libexec  /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/bin  /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/sbin
patching script interpreter paths in /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12
checking for references to /build in /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12...
moving /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/sbin/* to /nix/store/w060qhyr873ds8hkr87x0cchla0yz4q7-ntp-4.2.8p12/bin
```
