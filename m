From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: 1.3 -> 1.4
Date: Wed, 08 Aug 2018 20:07:45 +0000
Message-ID: <44750.c411535267@nixpkgs.nixlore.dev>
In-Reply-To: <44750@nixpkgs.nixlore.dev>
References: <44750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44750#issuecomment-411535267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44750&attempt_id=126b6633-7595-435d-8b26-50bc36a772da)

Attempted: libbytesize

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ac9qj41vlqqcsyq9fg8djyh5ka3h3chm-libbytesize-1.4-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ac9qj41vlqqcsyq9fg8djyh5ka3h3chm-libbytesize-1.4-dev/lib
patching script interpreter paths in /nix/store/ac9qj41vlqqcsyq9fg8djyh5ka3h3chm-libbytesize-1.4-dev
checking for references to /build in /nix/store/ac9qj41vlqqcsyq9fg8djyh5ka3h3chm-libbytesize-1.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0zgijldlhalhwh7ajgknfy0nb4wprnaa-libbytesize-1.4-devdoc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0zgijldlhalhwh7ajgknfy0nb4wprnaa-libbytesize-1.4-devdoc
checking for references to /build in /nix/store/0zgijldlhalhwh7ajgknfy0nb4wprnaa-libbytesize-1.4-devdoc...
/nix/store/s0libac3nl1b9pnz936np0acq2152ja0-libbytesize-1.4
```
