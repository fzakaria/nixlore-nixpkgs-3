From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.13 -> 0.13.1
Date: Sat, 31 Mar 2018 14:04:11 +0000
Message-ID: <38222.c377695314@nixpkgs.nixlore.dev>
In-Reply-To: <38222@nixpkgs.nixlore.dev>
References: <38222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38222#issuecomment-377695314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38222&attempt_id=9705c417-5093-4dd8-80ec-bf862aedbb07)

Attempted: json_c

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ckha7sbyy0la7qswa3b01n3wgnccqsf-json-c-0.13.1/lib
patching script interpreter paths in /nix/store/3ckha7sbyy0la7qswa3b01n3wgnccqsf-json-c-0.13.1
checking for references to /tmp/nix-build-json-c-0.13.1.drv-0 in /nix/store/3ckha7sbyy0la7qswa3b01n3wgnccqsf-json-c-0.13.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/1a516lbqqrx3l7di7a1zggn9d86ng4rs-json-c-0.13.1-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1a516lbqqrx3l7di7a1zggn9d86ng4rs-json-c-0.13.1-dev/lib
patching script interpreter paths in /nix/store/1a516lbqqrx3l7di7a1zggn9d86ng4rs-json-c-0.13.1-dev
checking for references to /tmp/nix-build-json-c-0.13.1.drv-0 in /nix/store/1a516lbqqrx3l7di7a1zggn9d86ng4rs-json-c-0.13.1-dev...
/nix/store/3ckha7sbyy0la7qswa3b01n3wgnccqsf-json-c-0.13.1
```
