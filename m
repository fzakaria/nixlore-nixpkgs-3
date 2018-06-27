From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird-emu: init at 1.4
Date: Wed, 27 Jun 2018 19:11:55 +0000
Message-ID: <42663.c400796962@nixpkgs.nixlore.dev>
In-Reply-To: <42663@nixpkgs.nixlore.dev>
References: <42663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42663#issuecomment-400796962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42663&attempt_id=fdca5271-064c-4234-945d-32f5e1b817a8)

Attempted: firebird-emu

Partial log (click to expand)
```
<artificial>:(.text+0x9fb4): relocation truncated to fit: R_AARCH64_LDST64_ABS_LO12_NC against symbol `translation_sp' defined in .data section in asmcode_aarch64.o
<artificial>:(.text+0x9fb4): warning: One possible cause of this error is that the symbol is being referenced in the indicated code as if it had a larger alignment than was declared where it was defined.
<artificial>:(.text+0xa000): relocation truncated to fit: R_AARCH64_LDST64_ABS_LO12_NC against symbol `translation_sp' defined in .data section in asmcode_aarch64.o
<artificial>:(.text+0xa000): warning: One possible cause of this error is that the symbol is being referenced in the indicated code as if it had a larger alignment than was declared where it was defined.
<artificial>:(.text+0xa078): relocation truncated to fit: R_AARCH64_LDST64_ABS_LO12_NC against symbol `translation_sp' defined in .data section in asmcode_aarch64.o
<artificial>:(.text+0xa078): warning: One possible cause of this error is that the symbol is being referenced in the indicated code as if it had a larger alignment than was declared where it was defined.
collect2: error: ld returned 1 exit status
make: *** [Makefile:338: firebird-emu] Error 1
builder for '/nix/store/iab872rn7kpapp6hk8i2kgvfmznl24rd-firebird-emu-1.4.drv' failed with exit code 2
error: build of '/nix/store/iab872rn7kpapp6hk8i2kgvfmznl24rd-firebird-emu-1.4.drv' failed
```
