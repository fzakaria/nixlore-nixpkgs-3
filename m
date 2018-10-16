From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.5.1 -> 3.6.0
Date: Tue, 16 Oct 2018 04:58:38 +0000
Message-ID: <48510.c430100995@nixpkgs.nixlore.dev>
In-Reply-To: <48510@nixpkgs.nixlore.dev>
References: <48510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48510#issuecomment-430100995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48510&attempt_id=ce94ac9e-a8b0-4f09-98b0-a2ef12a9fdf6)

Attempted: gzdoom

Partial log (click to expand)
```
[100%] Built target zd_extra_pk3
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k27j9j4qmi1nr6d48g0hc67l9f2qk1a7-gzdoom-3.6.0
shrinking /nix/store/k27j9j4qmi1nr6d48g0hc67l9f2qk1a7-gzdoom-3.6.0/lib/gzdoom/gzdoom
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k27j9j4qmi1nr6d48g0hc67l9f2qk1a7-gzdoom-3.6.0/lib  /nix/store/k27j9j4qmi1nr6d48g0hc67l9f2qk1a7-gzdoom-3.6.0/bin
patching script interpreter paths in /nix/store/k27j9j4qmi1nr6d48g0hc67l9f2qk1a7-gzdoom-3.6.0
checking for references to /build in /nix/store/k27j9j4qmi1nr6d48g0hc67l9f2qk1a7-gzdoom-3.6.0...
```
