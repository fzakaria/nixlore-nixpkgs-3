From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 11:20:04 +0000
Message-ID: <40430.c388619441@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388619441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40430&attempt_id=941c9622-96a5-41e6-8566-959b80de483e)

Attempted: giac

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wn2lkbl6b8j42gqxw43q9bbhhfd8py1h-giac-1.4.9-59/lib  /nix/store/wn2lkbl6b8j42gqxw43q9bbhhfd8py1h-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/wn2lkbl6b8j42gqxw43q9bbhhfd8py1h-giac-1.4.9-59
/nix/store/wn2lkbl6b8j42gqxw43q9bbhhfd8py1h-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/wn2lkbl6b8j42gqxw43q9bbhhfd8py1h-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/cykhvwa16lasn30sqmdngckxagzhqip3-giac-1.4.9-59-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cykhvwa16lasn30sqmdngckxagzhqip3-giac-1.4.9-59-doc
checking for references to /build in /nix/store/cykhvwa16lasn30sqmdngckxagzhqip3-giac-1.4.9-59-doc...
/nix/store/wn2lkbl6b8j42gqxw43q9bbhhfd8py1h-giac-1.4.9-59
```
