From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 18:19:06 +0000
Message-ID: <45970.c418172710@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418172710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=04780c93-fd06-44a4-a5bc-336a82f4d885)

Attempted: skawarePackages.nsss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c703lk32lhxf0s7p38m5b9li3p80434c-nsss-0.0.1.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c703lk32lhxf0s7p38m5b9li3p80434c-nsss-0.0.1.0-doc
checking for references to /build in /nix/store/c703lk32lhxf0s7p38m5b9li3p80434c-nsss-0.0.1.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/fjwwx56gygawfal500f32f3rngsfz51r-nsss-0.0.1.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fjwwx56gygawfal500f32f3rngsfz51r-nsss-0.0.1.0
checking for references to /build in /nix/store/fjwwx56gygawfal500f32f3rngsfz51r-nsss-0.0.1.0...
Checking for remaining source files
/nix/store/g3vl2kkjqhnxyvcpqb6xpy66gp633vdv-nsss-0.0.1.0-bin
```
