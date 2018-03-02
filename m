From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: init at 0.2.2
Date: Fri, 02 Mar 2018 23:20:39 +0000
Message-ID: <36225.c370085015@nixpkgs.nixlore.dev>
In-Reply-To: <36225@nixpkgs.nixlore.dev>
References: <36225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36225#issuecomment-370085015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36225&attempt_id=f825af0a-610b-4d75-b8f6-b0147b52bd25)

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-stubby-0.2.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-stubby-0.2.2.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2/bin  /nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2/sbin
patching script interpreter paths in /nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2
/nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2/sbin/stubby-setdns-macos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
moving /nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2/sbin/* to /nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2/bin
/nix/store/nh8kixsa7r0am67dq9zgs5lpcxp8q830-stubby-0.2.2
```
