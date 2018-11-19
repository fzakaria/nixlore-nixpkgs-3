From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-awesome_5: 5.1.0 -> 5.5.0
Date: Mon, 19 Nov 2018 18:45:17 +0000
Message-ID: <50756.c439999420@nixpkgs.nixlore.dev>
In-Reply-To: <50756@nixpkgs.nixlore.dev>
References: <50756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50756#issuecomment-439999420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50756&attempt_id=b66eef16-8deb-4a69-a584-555a5636131a)

Attempted: font-awesome_5

Partial log (click to expand)
```
4f4cb7c2f55d14d24f10390ebfeab0d25af612f3
  inflating: /nix/store/rk02imxhnmcy571ha04d2b5m31r49wvd-font-awesome-5.5.0/share/fonts/opentype/Font Awesome 5 Brands-Regular-400.otf
Archive:  /private/tmp/nix-build-font-awesome-5.5.0.drv-0/file
4f4cb7c2f55d14d24f10390ebfeab0d25af612f3
  inflating: /nix/store/rk02imxhnmcy571ha04d2b5m31r49wvd-font-awesome-5.5.0/share/fonts/opentype/Font Awesome 5 Free-Regular-400.otf
Archive:  /private/tmp/nix-build-font-awesome-5.5.0.drv-0/file
4f4cb7c2f55d14d24f10390ebfeab0d25af612f3
  inflating: /nix/store/rk02imxhnmcy571ha04d2b5m31r49wvd-font-awesome-5.5.0/share/fonts/opentype/Font Awesome 5 Free-Solid-900.otf
fixed-output derivation produced path '/nix/store/6r00asmdxd5baj4fmdjq8h0zpn6crfk3-font-awesome-5.5.0' with sha256 hash '1drjc40glfqhwmfn3s4gz8hz1x0ncrwdr9n1i25m1l7pvsk26f5f' instead of the expected hash '17n2f9hwv15gm7g9zfj2xp3fvzia9a694h7q7cxg5kgyhfdfwqi5'
error: build of '/nix/store/f6dfbq1cfz5qrqfx6w6rsgs8f2rf63sd-font-awesome-5.5.0.drv' failed
```
