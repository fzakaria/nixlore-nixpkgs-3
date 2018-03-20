From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: 5.8.0 -> 5.9.0
Date: Tue, 20 Mar 2018 08:28:06 +0000
Message-ID: <37415.c374513690@nixpkgs.nixlore.dev>
In-Reply-To: <37415@nixpkgs.nixlore.dev>
References: <37415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37415#issuecomment-374513690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37415&attempt_id=772dce43-c32e-4982-8899-6bc9b038ddd2)

Attempted: digikam

Partial log (click to expand)
```
shrinking /nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0/lib/libdigikamgui.so.5.9.0
gzipping man pages under /nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0/lib  /nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0/bin
patching script interpreter paths in /nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0
/nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0/share/digikam/utils/digikam-camera: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0/bin/.cleanup_digikamdb-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-digikam-5.9.0.drv-0 in /nix/store/8msc0ipnrqc4d5qwabj2s6i6bsflgzvs-digikam-5.9.0...
postPatchMkspecs
postPatchMkspecs
```
