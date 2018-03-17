From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.6 -> 0.7.7
Date: Sat, 17 Mar 2018 18:27:38 +0000
Message-ID: <37266.c373942061@nixpkgs.nixlore.dev>
In-Reply-To: <37266@nixpkgs.nixlore.dev>
References: <37266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37266#issuecomment-373942061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37266&attempt_id=225d5323-935f-475c-9f53-b2c2fb8f4c26)

Attempted: appstream-glib

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4czl1c95kivj57wa3rhdsd4lqkfz6b8-appstream-glib-0.7.7-dev/lib
patching script interpreter paths in /nix/store/r4czl1c95kivj57wa3rhdsd4lqkfz6b8-appstream-glib-0.7.7-dev
checking for references to /build in /nix/store/r4czl1c95kivj57wa3rhdsd4lqkfz6b8-appstream-glib-0.7.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wyjpa4ms7j217gvdr80zhma4g00a0lli-appstream-glib-0.7.7-man
gzipping man pages under /nix/store/wyjpa4ms7j217gvdr80zhma4g00a0lli-appstream-glib-0.7.7-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wyjpa4ms7j217gvdr80zhma4g00a0lli-appstream-glib-0.7.7-man
checking for references to /build in /nix/store/wyjpa4ms7j217gvdr80zhma4g00a0lli-appstream-glib-0.7.7-man...
/nix/store/928ibvm0ljcwz8k3r9mfjq009n5byc3a-appstream-glib-0.7.7
```
