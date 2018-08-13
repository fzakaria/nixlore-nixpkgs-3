From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: 3.3.2 -> 3.3.3
Date: Mon, 13 Aug 2018 09:30:03 +0000
Message-ID: <44974.c412460694@nixpkgs.nixlore.dev>
In-Reply-To: <44974@nixpkgs.nixlore.dev>
References: <44974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44974#issuecomment-412460694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44974&attempt_id=a065611d-ad64-47d9-8744-89e01c48f756)

Attempted: reason

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qjf5mp3n4aizj9ww6agw5yr3wx2fw8yb-ocaml-merlin_extend-0.3
patching script interpreter paths in /nix/store/qjf5mp3n4aizj9ww6agw5yr3wx2fw8yb-ocaml-merlin_extend-0.3
checking for references to /build in /nix/store/qjf5mp3n4aizj9ww6agw5yr3wx2fw8yb-ocaml-merlin_extend-0.3...
copying path '/nix/store/x31yr26xh0nhlxhhvc7xarfjr9l0wl8k-ocaml4.06.1-lwt_log-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ah59aqlw2mbrswwhb3v8nfpqg26bpda2-ocaml4.06.1-lwt_react-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jv739a6n41hc583k0fmz82a8l0plz75d-ocaml4.06.1-lambda-term-1.13' from 'https://cache.nixos.org'...
copying path '/nix/store/ym82r9s4k2xs1k72xwwjyzgc8mrwkk1k-utop-2.2.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/gx18igk88dd66fffgwmam63d5hqrks8h-ocaml-reason-3.3.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gx18igk88dd66fffgwmam63d5hqrks8h-ocaml-reason-3.3.3.drv' failed
```
