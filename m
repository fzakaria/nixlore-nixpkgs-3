From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Sat, 24 Nov 2018 11:38:21 +0000
Message-ID: <50873.c441361737@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441361737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=8d532bf3-162e-4347-bc4f-059006f26156)

Attempted: openiscsi

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/lib  /nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/sbin
patching script interpreter paths in /nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877
/nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/sbin/iscsi-gen-initiatorname: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
/nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/sbin/iscsi_offload: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
/nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/sbin/iscsi_fw_login: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
/nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/sbin/iscsi_discovery: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877...
moving /nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/sbin/* to /nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877/bin
/nix/store/ni3jgzkzlwlrrx9kll9h7z7xbr20m6sc-open-iscsi-2.0.877
```
