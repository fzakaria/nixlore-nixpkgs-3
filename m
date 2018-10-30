From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 13:09:00 +0000
Message-ID: <49455.c434293993@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434293993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=382a9e41-a3b8-4ab2-9210-3779bcbb4385)

Attempted: gcc6

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/06r8w6rjgqnciwppa23k37yilk8qjd7w-gcc-wrapper-6.5.0
patching script interpreter paths in /nix/store/06r8w6rjgqnciwppa23k37yilk8qjd7w-gcc-wrapper-6.5.0
checking for references to /build in /nix/store/06r8w6rjgqnciwppa23k37yilk8qjd7w-gcc-wrapper-6.5.0...
/nix/store/06r8w6rjgqnciwppa23k37yilk8qjd7w-gcc-wrapper-6.5.0
```
