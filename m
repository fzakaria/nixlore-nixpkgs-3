From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsurf.buildsystem: 1.6 -> 1.7
Date: Fri, 07 Sep 2018 00:53:57 +0000
Message-ID: <46249.c419286547@nixpkgs.nixlore.dev>
In-Reply-To: <46249@nixpkgs.nixlore.dev>
References: <46249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46249#issuecomment-419286547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46249&attempt_id=fcb2a771-05f8-4253-95da-54be694d92d5)

Attempted: netsurf.buildsystem

Partial log (click to expand)
```
for C in jenkins-build.sh; do \
        cp citools/$C /nix/store/1j22q6lbhv9adr2d8a5xzkwdwhncwmdy-netsurf-buildsystem-1.7/share/netsurf-buildsystem/citools/; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1j22q6lbhv9adr2d8a5xzkwdwhncwmdy-netsurf-buildsystem-1.7
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1j22q6lbhv9adr2d8a5xzkwdwhncwmdy-netsurf-buildsystem-1.7
/nix/store/1j22q6lbhv9adr2d8a5xzkwdwhncwmdy-netsurf-buildsystem-1.7/share/netsurf-buildsystem/citools/jenkins-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/1j22q6lbhv9adr2d8a5xzkwdwhncwmdy-netsurf-buildsystem-1.7...
/nix/store/1j22q6lbhv9adr2d8a5xzkwdwhncwmdy-netsurf-buildsystem-1.7
```
