From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: apply other selected upstream fixes while rebuilding
Date: Tue, 18 Sep 2018 23:07:27 +0000
Message-ID: <46871.c422588133@nixpkgs.nixlore.dev>
In-Reply-To: <46871@nixpkgs.nixlore.dev>
References: <46871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46871#issuecomment-422588133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46871&attempt_id=bb864b24-d6c0-4a31-8fd2-1d9faff29ea4)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j88hc0jy0h1g350a7n0g2m29yfvvsrrn-musl-1.1.20-dev
patching script interpreter paths in /nix/store/j88hc0jy0h1g350a7n0g2m29yfvvsrrn-musl-1.1.20-dev
/nix/store/j88hc0jy0h1g350a7n0g2m29yfvvsrrn-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/j88hc0jy0h1g350a7n0g2m29yfvvsrrn-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/j88hc0jy0h1g350a7n0g2m29yfvvsrrn-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j88hc0jy0h1g350a7n0g2m29yfvvsrrn-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wv7cifd63c0ym1kf392a3sch4jrrfjsw-musl-1.1.20-debug
patching script interpreter paths in /nix/store/wv7cifd63c0ym1kf392a3sch4jrrfjsw-musl-1.1.20-debug
checking for references to /build in /nix/store/wv7cifd63c0ym1kf392a3sch4jrrfjsw-musl-1.1.20-debug...
/nix/store/mbi77di3ndy5kq3j1a0420pwz5h11ywh-musl-1.1.20
```
