From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tengine: init init at v2.2.2
Date: Wed, 08 Aug 2018 08:56:08 +0000
Message-ID: <44146.c411336231@nixpkgs.nixlore.dev>
In-Reply-To: <44146@nixpkgs.nixlore.dev>
References: <44146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44146#issuecomment-411336231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44146&attempt_id=d56c80b4-8da0-4a07-848e-cad6658bcc63)

Attempted: tengine

Partial log (click to expand)
```
test -f 'src/http/modules/ngx_http_ssl_module.h' && cp 'src/http/modules/ngx_http_ssl_module.h' '/nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2/include'
test -f 'src/http/modules/ngx_http_reqstat.h' && cp 'src/http/modules/ngx_http_reqstat.h' '/nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2/include'
test -f 'objs/ngx_auto_headers.h'  && cp 'objs/ngx_auto_headers.h' '/nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2/include'
test -f 'objs/ngx_auto_config.h' && cp 'objs/ngx_auto_config.h' '/nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2/include'
make[1]: Leaving directory '/private/tmp/nix-build-tengine-2.2.2.drv-0/tengine-tengine-2.2.2'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2/bin
patching script interpreter paths in /nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2
/nix/store/gpz1sh6c7b7ahqc2c2ah56knbyj1d9r3-tengine-2.2.2/bin/dso_tool: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
```
