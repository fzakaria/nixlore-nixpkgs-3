From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: add CONFIG_KEY_DH_OPERATIONS
Date: Tue, 15 May 2018 12:19:23 +0000
Message-ID: <40546.c389146250@nixpkgs.nixlore.dev>
In-Reply-To: <40546@nixpkgs.nixlore.dev>
References: <40546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40546#issuecomment-389146250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40546&attempt_id=3e0dce56-ae53-4d86-aaaa-93364383fb72)

Attempted: linux

Partial log (click to expand)
```
GOT: #
GOT: # configuration written to .config
GOT: #
GOT: make[1]: Leaving directory '/build/linux-4.14.40/build'
GOT: make: Leaving directory '/build/linux-4.14.40'
warning: unused option: ARM_KPROBES_TEST
error: unused option: CONFIG_KEY_DH_OPERATIONS
builder for '/nix/store/shxnmj39fa049hwvm4djllpf6skl564m-linux-config-4.14.40.drv' failed with exit code 255
cannot build derivation '/nix/store/bqgkh0dilrwjcca5ah8fv4iqxyrg2gqx-linux-4.14.40.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bqgkh0dilrwjcca5ah8fv4iqxyrg2gqx-linux-4.14.40.drv' failed
```
