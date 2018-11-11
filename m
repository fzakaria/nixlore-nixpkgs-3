From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Sun, 11 Nov 2018 07:58:46 +0000
Message-ID: <50068.c437650785@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-437650785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=a6562f0f-38fe-472c-8e95-83a7b68be344)

Attempted: wireshark, openshot-qt, konsole

Partial log (click to expand)
```
shrinking /nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1/lib/qt-5.11/plugins/konsolepart.so
shrinking /nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1/bin/konsole
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1/lib  /nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1/bin
patching script interpreter paths in /nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1
/nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1/bin/konsoleprofile: interpreter directive changed from "/bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h3j13qc7hj862v6bqw9kz0aiha3c1zlf-konsole-18.08.1...
postPatchMkspecs
postPatchMkspecs
error: build of '/nix/store/faa1klh6vlvlcz4pnyxdqp00pnw1x1mi-openshot-qt-2.4.2.drv' failed
```
