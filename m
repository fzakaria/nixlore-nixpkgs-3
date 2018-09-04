From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.22 -> 9.24 (security)
Date: Tue, 04 Sep 2018 17:08:50 +0000
Message-ID: <46047.c418445771@nixpkgs.nixlore.dev>
In-Reply-To: <46047@nixpkgs.nixlore.dev>
References: <46047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46047#issuecomment-418445771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46047&attempt_id=a709f36f-cc38-411a-9d35-5afaf9d9daa0)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kpfs5sfnan6xgpshxvw68wd7n8xwanqa-ghostscript-9.24-man
gzipping man pages under /nix/store/kpfs5sfnan6xgpshxvw68wd7n8xwanqa-ghostscript-9.24-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kpfs5sfnan6xgpshxvw68wd7n8xwanqa-ghostscript-9.24-man
checking for references to /build in /nix/store/kpfs5sfnan6xgpshxvw68wd7n8xwanqa-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/v2gvb7vwbigd90apvci0ghfxaynhbhas-ghostscript-9.24-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v2gvb7vwbigd90apvci0ghfxaynhbhas-ghostscript-9.24-doc
checking for references to /build in /nix/store/v2gvb7vwbigd90apvci0ghfxaynhbhas-ghostscript-9.24-doc...
/nix/store/s9lhh0xbybl4bpifk6c8lzgv9b18ixiq-ghostscript-9.24
```
