From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 3.3.5 -> 3.4.1
Date: Thu, 01 Mar 2018 14:12:57 +0000
Message-ID: <36110.c369603645@nixpkgs.nixlore.dev>
In-Reply-To: <36110@nixpkgs.nixlore.dev>
References: <36110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36110#issuecomment-369603645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36110&attempt_id=10f0bd4a-b6a0-4f20-b95c-3139deed2057)

Partial log (click to expand)
```
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -d /nix/store/q234rd1y99qrjbklq5pq8667yp5n7y24-ccache-3.4.1-man/share/man/man1
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ./ccache.1 /nix/store/q234rd1y99qrjbklq5pq8667yp5n7y24-ccache-3.4.1-man/share/man/man1/
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6f5yv3jg1gwf29fa8a1pa76ngfrdghj3-ccache-3.4.1/bin
patching script interpreter paths in /nix/store/6f5yv3jg1gwf29fa8a1pa76ngfrdghj3-ccache-3.4.1
gzipping man pages under /nix/store/q234rd1y99qrjbklq5pq8667yp5n7y24-ccache-3.4.1-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/q234rd1y99qrjbklq5pq8667yp5n7y24-ccache-3.4.1-man
/nix/store/6f5yv3jg1gwf29fa8a1pa76ngfrdghj3-ccache-3.4.1
```
