From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:16:56 +0000
Message-ID: <35658.c368670710@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368670710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35658&attempt_id=c437ae7d-0b00-4c0a-8f32-f2ca8304dbc3)

Partial log (click to expand)
```
-- Installing: /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/lib/pkgconfig/avro-c.pc
-- Installing: /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/bin/avrocat
-- Installing: /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/bin/avroappend
-- Installing: /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/bin/avropipe
-- Installing: /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/bin/avromod
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/lib  /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2/bin
patching script interpreter paths in /nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2
/nix/store/6q14zqr83k24c9v52w7jji8vlr0amprs-avro-c-1.8.2
```
