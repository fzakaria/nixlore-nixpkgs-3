From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.qtconsole: 4.4.1 -> 4.4.2
Date: Fri, 09 Nov 2018 00:56:04 +0000
Message-ID: <49963.c437211436@nixpkgs.nixlore.dev>
In-Reply-To: <49963@nixpkgs.nixlore.dev>
References: <49963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49963#issuecomment-437211436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49963&attempt_id=e7cb392d-048e-4e84-8d42-16da456dd5ce)

Attempted: python36Packages.qtconsole

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2/lib  /nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2/bin
patching script interpreter paths in /nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2
checking for references to /build in /nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2...
wrapping `/nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2/bin/jupyter-qtconsole'...
postPatchMkspecs
/nix/store/fmyhlz230zqwdw6wijyfwqwzbh4knmb7-python3.6-qtconsole-4.4.2
```
