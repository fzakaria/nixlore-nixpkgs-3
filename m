From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.16 -> 2.4.18
Date: Sat, 10 Nov 2018 19:47:58 +0000
Message-ID: <50205.c437615049@nixpkgs.nixlore.dev>
In-Reply-To: <50205@nixpkgs.nixlore.dev>
References: <50205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50205#issuecomment-437615049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50205&attempt_id=e0259b3c-207a-43b6-a87b-d9c8404024fe)

Attempted: bzflag

Partial log (click to expand)
```
shrinking /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/lib/bzflag/nagware.so
shrinking /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/bin/bzfs
shrinking /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/bin/bzadmin
shrinking /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/bin/bzflag
gzipping man pages under /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/lib  /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18/bin
patching script interpreter paths in /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18
checking for references to /build in /nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18...
/nix/store/w0ymj7a7ci9g4g0s665sijxsxlfpf54q-bzflag-2.4.18
```
