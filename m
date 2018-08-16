From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.6 -> 2.3.7
Date: Thu, 16 Aug 2018 19:08:18 +0000
Message-ID: <45133.c413652979@nixpkgs.nixlore.dev>
In-Reply-To: <45133@nixpkgs.nixlore.dev>
References: <45133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45133#issuecomment-413652979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45133&attempt_id=37feda28-6cda-4e40-9fc4-db7c84c9e8cc)

Attempted: unixODBC

Partial log (click to expand)
```
shrinking /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/bin/isql
shrinking /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/lib/libodbccr.so.2.0.0
shrinking /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/lib/libodbc.so.2.0.0
shrinking /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/lib/libodbcinst.so.2.0.0
gzipping man pages under /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/lib  /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7/bin
patching script interpreter paths in /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7
checking for references to /build in /nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7...
/nix/store/i11z4avznsarwqc8v87czfwimzj5ywkf-unixODBC-2.3.7
```
