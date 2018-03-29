From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: 5.7 -> 5.7.1
Date: Thu, 29 Mar 2018 18:31:42 +0000
Message-ID: <38060.c377330267@nixpkgs.nixlore.dev>
In-Reply-To: <38060@nixpkgs.nixlore.dev>
References: <38060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38060#issuecomment-377330267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38060&attempt_id=b3e08cd8-4163-4c11-9d7a-3614282ec1d0)

Attempted: polyml

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-polyml-5.7.1.drv-0/source/modules'
make[2]: Leaving directory '/private/tmp/nix-build-polyml-5.7.1.drv-0/source/modules'
make[1]: Leaving directory '/private/tmp/nix-build-polyml-5.7.1.drv-0/source/modules'
post-installation fixup
gzipping man pages under /nix/store/kpyqijnrwmapiax29xsgw47gnzg07l5v-polyml-5.7.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpyqijnrwmapiax29xsgw47gnzg07l5v-polyml-5.7.1/lib  /nix/store/kpyqijnrwmapiax29xsgw47gnzg07l5v-polyml-5.7.1/bin
patching script interpreter paths in /nix/store/kpyqijnrwmapiax29xsgw47gnzg07l5v-polyml-5.7.1
/nix/store/kpyqijnrwmapiax29xsgw47gnzg07l5v-polyml-5.7.1/bin/polyc: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/kpyqijnrwmapiax29xsgw47gnzg07l5v-polyml-5.7.1
```
