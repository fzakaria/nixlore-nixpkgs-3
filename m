From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 21:43:35 +0000
Message-ID: <39940.c386446676@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386446676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=f099eda3-d906-4d6a-b6f5-39a6b19f0743)

Attempted: gettext

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.ICU

Partial log (click to expand)
```
/nix/store/vm8hpkm745hq44jclmis86r1j4n56450-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f0s8jwm3ks566k5dlyr5nmi5j1ghnji1-bash-4.4-p19/bin/sh"
/nix/store/vm8hpkm745hq44jclmis86r1j4n56450-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f0s8jwm3ks566k5dlyr5nmi5j1ghnji1-bash-4.4-p19/bin/sh"
/nix/store/vm8hpkm745hq44jclmis86r1j4n56450-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f0s8jwm3ks566k5dlyr5nmi5j1ghnji1-bash-4.4-p19/bin/sh"
/nix/store/vm8hpkm745hq44jclmis86r1j4n56450-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f0s8jwm3ks566k5dlyr5nmi5j1ghnji1-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vm8hpkm745hq44jclmis86r1j4n56450-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/0rw3w6b0yx0k52vjbsn92r8dibzz4pvy-gettext-0.19.8-info
strip is /nix/store/gfgsq9kswkp9779rj84nmql5qxkj6rxp-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0rw3w6b0yx0k52vjbsn92r8dibzz4pvy-gettext-0.19.8-info
checking for references to /build in /nix/store/0rw3w6b0yx0k52vjbsn92r8dibzz4pvy-gettext-0.19.8-info...
/nix/store/z5pdzwf6s1cj8vfqsrb112n2ccrkih45-gettext-0.19.8
```
