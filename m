From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Thu, 22 Nov 2018 08:08:06 +0000
Message-ID: <50851.c440945806@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440945806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50851&attempt_id=75b71289-b4a6-4138-a663-630e7992f2b9)

Attempted: mindforger

Partial log (click to expand)
```
shrinking /nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2/bin/mindforger
gzipping man pages under /nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2/lib  /nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2/bin
patching script interpreter paths in /nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2
checking for references to /build in /nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/72z1w4q6nmsjilsazpczj8xzlb7nw5w6-mindforger-1.48.2
```
