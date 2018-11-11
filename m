From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Sun, 11 Nov 2018 16:57:19 +0000
Message-ID: <49733.c437686131@nixpkgs.nixlore.dev>
In-Reply-To: <49733@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#issuecomment-437686131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49733&attempt_id=30f83b46-cc22-4aa2-be7e-f09bb559f97e)

Attempted: ocamlPackages.checkseum

Partial log (click to expand)
```
     SSE42(sse42);
     ^~~~~
crc32c.c:316:9: error: unknown register name '%ebx' in 'asm'
         __asm__("cpuid" \
         ^
crc32c.c:329:5: note: in expansion of macro 'SSE42'
     SSE42(sse42);
     ^~~~~
builder for '/nix/store/rvvjdaw0jm9hqhajrk1c2f835k1q9azw-ocaml4.06.1-checkseum-0.0.3.drv' failed with exit code 1
error: build of '/nix/store/rvvjdaw0jm9hqhajrk1c2f835k1q9azw-ocaml4.06.1-checkseum-0.0.3.drv' failed
```
