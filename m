From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [rdy]iproute: allow to load ebpf programs
Date: Tue, 07 Aug 2018 09:52:19 +0000
Message-ID: <44598.c411001373@nixpkgs.nixlore.dev>
In-Reply-To: <44598@nixpkgs.nixlore.dev>
References: <44598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44598#issuecomment-411001373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44598&attempt_id=38f28328-e33f-4885-b6f8-58a846d7ff62)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/sbin/nstat
shrinking /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/sbin/tc
shrinking /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/sbin/rtmon
gzipping man pages under /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/lib  /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/sbin
patching script interpreter paths in /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0
checking for references to /build in /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0...
moving /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/sbin/* to /nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0/bin
/nix/store/gqlsqb71hk1i0xl9drjxxr2f4s64sgcj-iproute2-4.17.0
```
