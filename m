From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijail: android-8.0.0_r34 -> android-9.0.0_r3
Date: Fri, 24 Aug 2018 16:46:57 +0000
Message-ID: <45590.c415816195@nixpkgs.nixlore.dev>
In-Reply-To: <45590@nixpkgs.nixlore.dev>
References: <45590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45590#issuecomment-415816195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45590&attempt_id=b1faaead-3cb8-4f97-aec0-44c57b5cd4dd)

Attempted: minijail

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3
shrinking /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3/bin/minijail0
shrinking /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3/lib/libminijailpreload.so
shrinking /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3/lib/libminijail.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3/lib  /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3/bin
patching script interpreter paths in /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3
checking for references to /build in /nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3...
/nix/store/ddzm5g6kdd1jvvy6h2y4qa9npfa80hal-minijail-android-9.0.0_r3
```
