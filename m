From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.hangul: 1.5.0 -> 1.5.1
Date: Wed, 08 Aug 2018 22:08:15 +0000
Message-ID: <44771.c411568866@nixpkgs.nixlore.dev>
In-Reply-To: <44771@nixpkgs.nixlore.dev>
References: <44771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44771#issuecomment-411568866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44771&attempt_id=74d87d4f-9170-468c-b6ff-0a3c2222757d)

Attempted: ibus-engines.hangul

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-ibus-hangul-1.5.1.drv-0/ibus-hangul-1.5.1'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1
shrinking /nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1/libexec/ibus-engine-hangul
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1/libexec  /nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1/bin 
patching script interpreter paths in /nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1
/nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1/libexec/ibus-setup-hangul: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-ibus-hangul-1.5.1.drv-0 in /nix/store/8sspvcraqlizps9asq2q4clkgh18cj3d-ibus-hangul-1.5.1...
```
