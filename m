From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.17 -> 4.18
Date: Sun, 04 Mar 2018 18:17:27 +0000
Message-ID: <35926.c370250722@nixpkgs.nixlore.dev>
In-Reply-To: <35926@nixpkgs.nixlore.dev>
References: <35926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35926#issuecomment-370250722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35926&attempt_id=66256eed-6988-4162-8ab5-6465f93bb01e)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wp25w8wfa4j0ryn9kkkvb59alf69i14a-nspr-4.18/lib
patching script interpreter paths in /nix/store/wp25w8wfa4j0ryn9kkkvb59alf69i14a-nspr-4.18
checking for references to /build in /nix/store/wp25w8wfa4j0ryn9kkkvb59alf69i14a-nspr-4.18...
shrinking RPATHs of ELF executables and libraries in /nix/store/0wc7ikx68zpyxgdb7s6nzagh8michn4y-nspr-4.18-dev
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wc7ikx68zpyxgdb7s6nzagh8michn4y-nspr-4.18-dev/lib  /nix/store/0wc7ikx68zpyxgdb7s6nzagh8michn4y-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/0wc7ikx68zpyxgdb7s6nzagh8michn4y-nspr-4.18-dev
/nix/store/0wc7ikx68zpyxgdb7s6nzagh8michn4y-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/j6w0s3b8xvbhknn4fnw09l13cc70xrb4-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0wc7ikx68zpyxgdb7s6nzagh8michn4y-nspr-4.18-dev...
/nix/store/wp25w8wfa4j0ryn9kkkvb59alf69i14a-nspr-4.18
```
