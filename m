From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite{,-analyzer}: use the same src
Date: Wed, 23 May 2018 09:30:42 +0000
Message-ID: <40945.c391283511@nixpkgs.nixlore.dev>
In-Reply-To: <40945@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945#issuecomment-391283511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40945&attempt_id=c78bb838-3f91-4cb7-9771-fa71c4571945)

Attempted: sqlite, sqlite-analyzer

Partial log (click to expand)
```
separating debug info from /nix/store/v2xbqf26dg949pdkzv3m1x1v46qf2qm8-sqlite-3.23.1/lib/libsqlite3.so.0.8.6 (build ID f516aecd3fdf902cf3f69ba2333fcf38dac64a42)
shrinking RPATHs of ELF executables and libraries in /nix/store/v2xbqf26dg949pdkzv3m1x1v46qf2qm8-sqlite-3.23.1
shrinking /nix/store/v2xbqf26dg949pdkzv3m1x1v46qf2qm8-sqlite-3.23.1/lib/libsqlite3.so.0.8.6
patching script interpreter paths in /nix/store/v2xbqf26dg949pdkzv3m1x1v46qf2qm8-sqlite-3.23.1
checking for references to /build in /nix/store/v2xbqf26dg949pdkzv3m1x1v46qf2qm8-sqlite-3.23.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/bwy43p23isd93j4gp4wvmi3fsggyyncx-sqlite-3.23.1-debug
patching script interpreter paths in /nix/store/bwy43p23isd93j4gp4wvmi3fsggyyncx-sqlite-3.23.1-debug
checking for references to /build in /nix/store/bwy43p23isd93j4gp4wvmi3fsggyyncx-sqlite-3.23.1-debug...
/nix/store/clvv6n6jw92gc1zxjy8z96aimnv1m9qw-sqlite-3.23.1-bin
/nix/store/wnzfc00cb17cbybzydgvfhklvhqqdj29-sqlite-analyzer-3.23.1
```
