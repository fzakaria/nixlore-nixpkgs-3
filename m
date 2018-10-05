From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix icc profile validation
Date: Fri, 05 Oct 2018 07:38:29 +0000
Message-ID: <47903.c427274212@nixpkgs.nixlore.dev>
In-Reply-To: <47903@nixpkgs.nixlore.dev>
References: <47903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47903#issuecomment-427274212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47903&attempt_id=87545452-dfa0-41ba-9011-5b7a3d11ea11)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kaghvzzq67gh8vc9y49l13x53lxwqr03-ghostscript-9.24-man
gzipping man pages under /nix/store/kaghvzzq67gh8vc9y49l13x53lxwqr03-ghostscript-9.24-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kaghvzzq67gh8vc9y49l13x53lxwqr03-ghostscript-9.24-man
checking for references to /build in /nix/store/kaghvzzq67gh8vc9y49l13x53lxwqr03-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/815bzw5b6zrwlhiwvayj9zwwhmrhqh1h-ghostscript-9.24-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/815bzw5b6zrwlhiwvayj9zwwhmrhqh1h-ghostscript-9.24-doc
checking for references to /build in /nix/store/815bzw5b6zrwlhiwvayj9zwwhmrhqh1h-ghostscript-9.24-doc...
/nix/store/900ldasg3lbxg754py2phmay2s3mpqyi-ghostscript-9.24
```
