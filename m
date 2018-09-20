From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.22.0 -> 0.22.1
Date: Thu, 20 Sep 2018 11:07:43 +0000
Message-ID: <46952.c423143290@nixpkgs.nixlore.dev>
In-Reply-To: <46952@nixpkgs.nixlore.dev>
References: <46952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46952#issuecomment-423143290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46952&attempt_id=34ff7878-94b1-4350-bd54-d64cf084864b)

Attempted: crawl

Partial log (click to expand)
```
chown 2>/dev/null  /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1/bin/crawl || true
chmod 2>/dev/null  /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1/bin/crawl || true
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1
shrinking /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1/bin/crawl
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1/bin
patching script interpreter paths in /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1
checking for references to /build in /nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1...
/nix/store/6a54zmd9bjn17aqdwq9ic8sfa2dcv4xb-crawl-0.22.1
```
