From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: disable parallel building on Darwin
Date: Mon, 26 Nov 2018 19:39:17 +0000
Message-ID: <51066.c441770394@nixpkgs.nixlore.dev>
In-Reply-To: <51066@nixpkgs.nixlore.dev>
References: <51066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51066#issuecomment-441770394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51066&attempt_id=bcce46c0-9d1b-4c57-81b9-5ff16a8ba036)

Attempted: valgrind

Partial log (click to expand)
```
gzipping man pages under /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man
checking for references to /build in /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/sc7zy01jn3bpzc4hpir7rcb5gifgsw9z-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/sc7zy01jn3bpzc4hpir7rcb5gifgsw9z-valgrind-3.14.0-doc
checking for references to /build in /nix/store/sc7zy01jn3bpzc4hpir7rcb5gifgsw9z-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bhrs6qp3yfwqwjbr2wzc3id6pjgn2fky-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/bhrs6qp3yfwqwjbr2wzc3id6pjgn2fky-valgrind-3.14.0-debug
checking for references to /build in /nix/store/bhrs6qp3yfwqwjbr2wzc3id6pjgn2fky-valgrind-3.14.0-debug...
/nix/store/zh4cwj22498bkd1pcym5980i3qlsy5c8-valgrind-3.14.0
```
