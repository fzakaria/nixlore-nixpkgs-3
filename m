From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 16:33:20 +0000
Message-ID: <40430.c388639296@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388639296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40430&attempt_id=e03b2449-4f58-45df-b30e-3d869ca40b38)

Attempted: giac-with-xcas

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pz8p450az687i1vfn8c58f3wgwwil51p-giac-with-xcas-1.4.9-59/lib  /nix/store/pz8p450az687i1vfn8c58f3wgwwil51p-giac-with-xcas-1.4.9-59/bin
patching script interpreter paths in /nix/store/pz8p450az687i1vfn8c58f3wgwwil51p-giac-with-xcas-1.4.9-59
/nix/store/pz8p450az687i1vfn8c58f3wgwwil51p-giac-with-xcas-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/pz8p450az687i1vfn8c58f3wgwwil51p-giac-with-xcas-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/bxa1wmz6nyr8sar5kzzcymd79c7r0ijb-giac-with-xcas-1.4.9-59-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bxa1wmz6nyr8sar5kzzcymd79c7r0ijb-giac-with-xcas-1.4.9-59-doc
checking for references to /build in /nix/store/bxa1wmz6nyr8sar5kzzcymd79c7r0ijb-giac-with-xcas-1.4.9-59-doc...
/nix/store/pz8p450az687i1vfn8c58f3wgwwil51p-giac-with-xcas-1.4.9-59
```
