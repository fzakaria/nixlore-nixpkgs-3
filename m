From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for SSL in ocamlPackage.conduit.
Date: Tue, 15 May 2018 15:17:18 +0000
Message-ID: <40552.c389205369@nixpkgs.nixlore.dev>
In-Reply-To: <40552@nixpkgs.nixlore.dev>
References: <40552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40552#issuecomment-389205369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40552&attempt_id=ce6564a7-47d3-4305-a70c-bed6e07cb561)

Attempted: ocamlPackages.cohttp-lwt-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2
shrinking /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2/bin/cohttp-server-lwt
shrinking /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2/bin/cohttp-curl-lwt
shrinking /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2/bin/cohttp-proxy-lwt
shrinking /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2/lib/ocaml/4.05.0/site-lib/cohttp-lwt-unix/cohttp_lwt_unix.cmxs
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2/lib  /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2/bin
patching script interpreter paths in /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2
checking for references to /build in /nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2...
/nix/store/rbisr3j9jgnyb1s9vj7izm76pm28r15c-ocaml4.05.0-cohttp-lwt-unix-1.0.2
```
