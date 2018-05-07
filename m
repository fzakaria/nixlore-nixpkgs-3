From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.0 -> 0.3.2
Date: Mon, 07 May 2018 15:31:23 +0000
Message-ID: <40032.c387103753@nixpkgs.nixlore.dev>
In-Reply-To: <40032@nixpkgs.nixlore.dev>
References: <40032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40032#issuecomment-387103753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40032&attempt_id=56b584e3-f6ee-416e-9470-a62c8a29c767)

Attempted: sit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2
shrinking /nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2/bin/sit-web
shrinking /nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2/bin/sit
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2/bin
patching script interpreter paths in /nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2
checking for references to /build in /nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2...
/nix/store/v72s2h3gs2n5g2aivm9ghlknq4zk0n2h-sit-0.3.2
```
