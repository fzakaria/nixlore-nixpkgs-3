From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-desktop: 1.21.0 -> 1.20.3
Date: Mon, 19 Nov 2018 10:09:08 +0000
Message-ID: <50695.c439839364@nixpkgs.nixlore.dev>
In-Reply-To: <50695@nixpkgs.nixlore.dev>
References: <50695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50695#issuecomment-439839364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50695&attempt_id=c81b9915-a3a2-40aa-8f26-e324724b8aa6)

Attempted: mate.mate-desktop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3
shrinking /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3/lib/libmate-desktop-2.so.17.1.4
shrinking /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3/bin/.mate-about-wrapped
shrinking /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3/bin/.mate-color-select-wrapped
gzipping man pages under /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3/lib  /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3/bin
patching script interpreter paths in /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3
checking for references to /build in /nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3...
/nix/store/ga4v4vdfcg85hqxbvrl1808lmskfzfp4-mate-desktop-1.20.3
```
