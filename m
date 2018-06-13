From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: 2.5.0 -> 2.6.0
Date: Wed, 13 Jun 2018 15:17:46 +0000
Message-ID: <41926.c396975799@nixpkgs.nixlore.dev>
In-Reply-To: <41926@nixpkgs.nixlore.dev>
References: <41926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41926#issuecomment-396975799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41926&attempt_id=f0a17669-9200-47c4-86c4-da411230be03)

Attempted: yq

Partial log (click to expand)
```
/build/yq-2.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0/lib  /nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0/bin
patching script interpreter paths in /nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0
checking for references to /build in /nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0...
wrapping `/nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0/bin/xq'...
wrapping `/nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0/bin/yq'...
/nix/store/11iw84skak8ag78s93klhmn4mhz1v3qh-yq-2.6.0
```
