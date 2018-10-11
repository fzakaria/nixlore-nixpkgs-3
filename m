From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.24 -> 0.4.25
Date: Thu, 11 Oct 2018 13:22:54 +0000
Message-ID: <48210.c428953217@nixpkgs.nixlore.dev>
In-Reply-To: <48210@nixpkgs.nixlore.dev>
References: <48210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48210#issuecomment-428953217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48210&attempt_id=2e7365eb-2acc-4a37-9870-c9046ad13899)

Attempted: solc

Partial log (click to expand)
```
shrinking /nix/store/whmxqibc1xkhg641bmzivira410qbd6m-solc-0.4.25/lib/libevmasm.so
shrinking /nix/store/whmxqibc1xkhg641bmzivira410qbd6m-solc-0.4.25/lib/libdevcore.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whmxqibc1xkhg641bmzivira410qbd6m-solc-0.4.25/lib  /nix/store/whmxqibc1xkhg641bmzivira410qbd6m-solc-0.4.25/bin
patching script interpreter paths in /nix/store/whmxqibc1xkhg641bmzivira410qbd6m-solc-0.4.25
checking for references to /build in /nix/store/whmxqibc1xkhg641bmzivira410qbd6m-solc-0.4.25...
shrinking RPATHs of ELF executables and libraries in /nix/store/51cvgixb2075a1kd7s4dqwnqm2xdmvk4-solc-0.4.25-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/51cvgixb2075a1kd7s4dqwnqm2xdmvk4-solc-0.4.25-dev
checking for references to /build in /nix/store/51cvgixb2075a1kd7s4dqwnqm2xdmvk4-solc-0.4.25-dev...
```
