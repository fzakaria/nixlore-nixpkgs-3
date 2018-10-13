From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 0.8.1 -> 0.9
Date: Sat, 13 Oct 2018 19:43:58 +0000
Message-ID: <48332.c429569825@nixpkgs.nixlore.dev>
In-Reply-To: <48332@nixpkgs.nixlore.dev>
References: <48332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48332#issuecomment-429569825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48332&attempt_id=9de74ec1-01e3-4918-9281-6bb912cd444f)

Attempted: notmuch-bower

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9
shrinking /nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9/bin/bower
gzipping man pages under /nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9/bin
patching script interpreter paths in /nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9
checking for references to /build in /nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9...
/nix/store/dk7y2s3bap363gi5y4ak3g36pb1y1xz3-notmuch-bower-0.9
```
