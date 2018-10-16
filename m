From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1-init.sh failed with boot.initrd.network.enable
Date: Tue, 16 Oct 2018 07:30:17 +0000
Message-ID: <48160.c430131302@nixpkgs.nixlore.dev>
In-Reply-To: <48160@nixpkgs.nixlore.dev>
References: <48160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48160#issuecomment-430131302
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[fjlh0wnxjxf6vidydcnca8p2zpgmnkxw-stage-1-init.sh.gz](https://github.com/NixOS/nixpkgs/files/2481885/fjlh0wnxjxf6vidydcnca8p2zpgmnkxw-stage-1-init.sh.gz)

```
checking syntax
/nix/store/fjlh0wnxjxf6vidydcnca8p2zpgmnkxw-stage-1-init.sh: line 642: syntax error near unexpected token `('
/nix/store/fjlh0wnxjxf6vidydcnca8p2zpgmnkxw-stage-1-init.sh: line 642: `    echo "stage 2 init script ($targetRoot/$stage2Init) not found"'
```

```
 641 if ! test -e "$targetRoot/$stage2Init" -o ! -L "$targetRoot/$stage2Init"; then
 642     echo "stage 2 init script ($targetRoot/$stage2Init) not found"
 643     fail
 644 fi
```
