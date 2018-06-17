From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul 0.8.0 -> 0.10.0
Date: Sun, 17 Jun 2018 17:31:52 +0000
Message-ID: <40622.c397893900@nixpkgs.nixlore.dev>
In-Reply-To: <40622@nixpkgs.nixlore.dev>
References: <40622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40622#issuecomment-397893900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40622&attempt_id=0ca7fde5-8763-4392-959e-a81f47074af0)

Attempted: pijul

Partial log (click to expand)
```
source root is pijul-0.10.0
unpacking source archive /nix/store/j36ha3n1ppvkfcksv3f978wanxvqnir3-pijul-0.10.0-vendor
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Running cargo build --release
error: the lock file needs to be updated but --frozen was passed to prevent this
builder for '/nix/store/1lxv42jdwswriqc4ggf2kb6jkqipn02w-pijul-0.10.0.drv' failed with exit code 101
error: build of '/nix/store/1lxv42jdwswriqc4ggf2kb6jkqipn02w-pijul-0.10.0.drv' failed
```
