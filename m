From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2018e -> 2018g
Date: Fri, 02 Nov 2018 01:55:03 +0000
Message-ID: <49625.c435245984@nixpkgs.nixlore.dev>
In-Reply-To: <49625@nixpkgs.nixlore.dev>
References: <49625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49625#issuecomment-435245984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49625&attempt_id=d9b47549-aa09-4c73-a93a-03b4b95acf3d)

Attempted: tzdata

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vqgmh0q2knq397pbsigkwi1f6sn4m1if-tzdata-2018g-bin/bin
patching script interpreter paths in /nix/store/vqgmh0q2knq397pbsigkwi1f6sn4m1if-tzdata-2018g-bin
/nix/store/vqgmh0q2knq397pbsigkwi1f6sn4m1if-tzdata-2018g-bin/bin/tzselect: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
gzipping man pages under /nix/store/qvg9cdxd08a8ssl4kamca5x6mcdy46q7-tzdata-2018g-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qvg9cdxd08a8ssl4kamca5x6mcdy46q7-tzdata-2018g-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4mbp0nafvqqjc7qdpch0scm10chfh6f-tzdata-2018g-dev/lib
patching script interpreter paths in /nix/store/v4mbp0nafvqqjc7qdpch0scm10chfh6f-tzdata-2018g-dev
/nix/store/qg0ilm9hwbp2aag673llrm4ix2ysx74v-tzdata-2018g
```
