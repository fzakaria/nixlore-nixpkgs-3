From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: disable parallel building on Darwin
Date: Mon, 26 Nov 2018 17:22:55 +0000
Message-ID: <51066.c441723590@nixpkgs.nixlore.dev>
In-Reply-To: <51066@nixpkgs.nixlore.dev>
References: <51066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51066#issuecomment-441723590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51066&attempt_id=76e42639-7bf5-491a-aeab-9d1808158235)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man
gzipping man pages under /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man
checking for references to /build in /nix/store/7f2pi6gmvyxcsfziajixqfzfdl3j3wbs-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/sc7zy01jn3bpzc4hpir7rcb5gifgsw9z-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/sc7zy01jn3bpzc4hpir7rcb5gifgsw9z-valgrind-3.14.0-doc
checking for references to /build in /nix/store/sc7zy01jn3bpzc4hpir7rcb5gifgsw9z-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bhrs6qp3yfwqwjbr2wzc3id6pjgn2fky-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/bhrs6qp3yfwqwjbr2wzc3id6pjgn2fky-valgrind-3.14.0-debug
checking for references to /build in /nix/store/bhrs6qp3yfwqwjbr2wzc3id6pjgn2fky-valgrind-3.14.0-debug...
```
