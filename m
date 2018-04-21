From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.4 -> 7.6.6
Date: Sat, 21 Apr 2018 02:29:38 +0000
Message-ID: <39292.c383260755@nixpkgs.nixlore.dev>
In-Reply-To: <39292@nixpkgs.nixlore.dev>
References: <39292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39292#issuecomment-383260755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39292&attempt_id=90fc8aaf-e1e6-470d-b623-d445e94a4070)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kcwkfw58qk2izjad996i3sf3zjah6cnq-boehm-gc-7.6.6-dev
patching script interpreter paths in /nix/store/kcwkfw58qk2izjad996i3sf3zjah6cnq-boehm-gc-7.6.6-dev
checking for references to /build in /nix/store/kcwkfw58qk2izjad996i3sf3zjah6cnq-boehm-gc-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9jwfp43yfdjnqls26rqlr1yggnyqj4q7-boehm-gc-7.6.6-doc
patching script interpreter paths in /nix/store/9jwfp43yfdjnqls26rqlr1yggnyqj4q7-boehm-gc-7.6.6-doc
checking for references to /build in /nix/store/9jwfp43yfdjnqls26rqlr1yggnyqj4q7-boehm-gc-7.6.6-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/95a14ads6hzsd4zga8g92iw5fakyh7i3-boehm-gc-7.6.6-debug
patching script interpreter paths in /nix/store/95a14ads6hzsd4zga8g92iw5fakyh7i3-boehm-gc-7.6.6-debug
checking for references to /build in /nix/store/95a14ads6hzsd4zga8g92iw5fakyh7i3-boehm-gc-7.6.6-debug...
/nix/store/q295gikx5yl5nws2vyvzq9gl0605qvdc-boehm-gc-7.6.6
```
