From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: init at 1.10.45
Date: Sun, 08 Jul 2018 09:17:37 +0000
Message-ID: <43142.c403274324@nixpkgs.nixlore.dev>
In-Reply-To: <43142@nixpkgs.nixlore.dev>
References: <43142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43142#issuecomment-403274324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43142&attempt_id=d0329861-5813-426b-8baf-436c5960e998)

Attempted: super-productivity

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45
shrinking /nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45/libexec/superProductivity/libnode.so
shrinking /nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45/libexec/superProductivity/superproductivity
shrinking /nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45/libexec/superProductivity/libffmpeg.so
patching script interpreter paths in /nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45...
/nix/store/lwhr13k02sksh0n3mdf4vyllppns9i9r-super-productivity-1.10.45
```
