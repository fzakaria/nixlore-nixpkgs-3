From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.18 -> 4.19
Date: Sat, 31 Mar 2018 10:55:56 +0000
Message-ID: <38199.c377684624@nixpkgs.nixlore.dev>
In-Reply-To: <38199@nixpkgs.nixlore.dev>
References: <38199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38199#issuecomment-377684624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38199&attempt_id=bd04f8cc-73e1-45df-9886-7eb9066cae8b)

Attempted: nspr

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hhqbpdbpp3443j3ww0xd6hiwxx2ps86v-nspr-4.19/lib
patching script interpreter paths in /nix/store/hhqbpdbpp3443j3ww0xd6hiwxx2ps86v-nspr-4.19
checking for references to /build in /nix/store/hhqbpdbpp3443j3ww0xd6hiwxx2ps86v-nspr-4.19...
shrinking RPATHs of ELF executables and libraries in /nix/store/kghbzdk8j0zq1mqna4w8ibb2m4myhxgj-nspr-4.19-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kghbzdk8j0zq1mqna4w8ibb2m4myhxgj-nspr-4.19-dev/lib  /nix/store/kghbzdk8j0zq1mqna4w8ibb2m4myhxgj-nspr-4.19-dev/bin
patching script interpreter paths in /nix/store/kghbzdk8j0zq1mqna4w8ibb2m4myhxgj-nspr-4.19-dev
/nix/store/kghbzdk8j0zq1mqna4w8ibb2m4myhxgj-nspr-4.19-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kghbzdk8j0zq1mqna4w8ibb2m4myhxgj-nspr-4.19-dev...
/nix/store/hhqbpdbpp3443j3ww0xd6hiwxx2ps86v-nspr-4.19
```
