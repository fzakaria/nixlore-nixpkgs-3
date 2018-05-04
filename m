From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc49: backport retpoline support
Date: Fri, 04 May 2018 14:41:30 +0000
Message-ID: <39914.c386623023@nixpkgs.nixlore.dev>
In-Reply-To: <39914@nixpkgs.nixlore.dev>
References: <39914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39914#issuecomment-386623023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39914&attempt_id=46275b69-7608-44be-a619-08d5c9f84a42)

Attempted: foundationdb

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c4yv869p75lm8y6b472l0694dc87jy09-foundationdb-5.2.0pre1488_18f34548-lib/lib
patching script interpreter paths in /nix/store/c4yv869p75lm8y6b472l0694dc87jy09-foundationdb-5.2.0pre1488_18f34548-lib
checking for references to /build in /nix/store/c4yv869p75lm8y6b472l0694dc87jy09-foundationdb-5.2.0pre1488_18f34548-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/kv1acrdfbdms3y0a3iiyanjfqsl2js54-foundationdb-5.2.0pre1488_18f34548-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kv1acrdfbdms3y0a3iiyanjfqsl2js54-foundationdb-5.2.0pre1488_18f34548-dev
checking for references to /build in /nix/store/kv1acrdfbdms3y0a3iiyanjfqsl2js54-foundationdb-5.2.0pre1488_18f34548-dev...
/nix/store/qq8xfnz2r6s0p9zlv5n0a1ahq1v54sjl-foundationdb-5.1.7
/nix/store/ghbwyicmh69mwz2mz3qaxz6qll21bf4y-foundationdb-5.2.0pre1488_18f34548
/nix/store/fvcj689hxg7jcaw5ijph7p66nqzfc1lp-foundationdb-6.0.0pre1636_1265a7b6
```
