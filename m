From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [17.09] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 22:24:49 +0000
Message-ID: <37313.c374057890@nixpkgs.nixlore.dev>
In-Reply-To: <37313@nixpkgs.nixlore.dev>
References: <37313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37313#issuecomment-374057890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37313&attempt_id=0ca110ee-50f6-44d0-a417-4abfcc451808)

Attempted: nspr

Partial log (click to expand)
```
shrinking /nix/store/4mlw3ap5hhfhs48azaw7dylg0n9gyynx-nspr-4.18/lib/libplc4.so
stripping (with flags -S) in /nix/store/4mlw3ap5hhfhs48azaw7dylg0n9gyynx-nspr-4.18/lib
patching script interpreter paths in /nix/store/4mlw3ap5hhfhs48azaw7dylg0n9gyynx-nspr-4.18
checking for references to /build in /nix/store/4mlw3ap5hhfhs48azaw7dylg0n9gyynx-nspr-4.18...
shrinking RPATHs of ELF executables and libraries in /nix/store/yl7qw492zf5qwsr1ayfx8f43q6c60qi7-nspr-4.18-dev
stripping (with flags -S) in /nix/store/yl7qw492zf5qwsr1ayfx8f43q6c60qi7-nspr-4.18-dev/lib  /nix/store/yl7qw492zf5qwsr1ayfx8f43q6c60qi7-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/yl7qw492zf5qwsr1ayfx8f43q6c60qi7-nspr-4.18-dev
/nix/store/yl7qw492zf5qwsr1ayfx8f43q6c60qi7-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/yl7qw492zf5qwsr1ayfx8f43q6c60qi7-nspr-4.18-dev...
/nix/store/4mlw3ap5hhfhs48azaw7dylg0n9gyynx-nspr-4.18
```
