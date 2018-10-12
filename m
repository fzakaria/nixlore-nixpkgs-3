From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Fri, 12 Oct 2018 21:56:16 +0000
Message-ID: <48289.c429473756@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-429473756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48289&attempt_id=c191e027-0be7-4af6-8661-ba8ece44967f)

Attempted: dnscrypt-proxy2, json-to-toml

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xgzy551z9h9ray6pwm2lai81fagqvwk9-dnscrypt-proxy-2.0.17-bin
shrinking /nix/store/xgzy551z9h9ray6pwm2lai81fagqvwk9-dnscrypt-proxy-2.0.17-bin/bin/dnscrypt-proxy
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xgzy551z9h9ray6pwm2lai81fagqvwk9-dnscrypt-proxy-2.0.17-bin/bin
patching script interpreter paths in /nix/store/xgzy551z9h9ray6pwm2lai81fagqvwk9-dnscrypt-proxy-2.0.17-bin
checking for references to /build in /nix/store/xgzy551z9h9ray6pwm2lai81fagqvwk9-dnscrypt-proxy-2.0.17-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/xgzy551z9h9ray6pwm2lai81fagqvwk9-dnscrypt-proxy-2.0.17-bin
/nix/store/a7cr7acjqi27h8bhcb98iv9rmn9pvkjk-json-to-toml-20181012.210909-bin
```
