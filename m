From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: delete empty nix file
Date: Wed, 25 Jul 2018 21:28:25 +0000
Message-ID: <44109.c407901807@nixpkgs.nixlore.dev>
In-Reply-To: <44109@nixpkgs.nixlore.dev>
References: <44109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44109#issuecomment-407901807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44109&attempt_id=b8a7e10d-47b4-4123-8143-c92365a5fe0b)

Attempted: azure-cli

Partial log (click to expand)
```
shrinking /nix/store/09dvhxzs1lxvbhkqgya95sr960cflzh3-node-azure-cli-0.10.19/lib/node_modules/azure-cli/node_modules/fibers/bin/linux-ia32-48/fibers.node
shrinking /nix/store/09dvhxzs1lxvbhkqgya95sr960cflzh3-node-azure-cli-0.10.19/lib/node_modules/azure-cli/node_modules/fibers/bin/linux-ia32-46/fibers.node
patching script interpreter paths in /nix/store/09dvhxzs1lxvbhkqgya95sr960cflzh3-node-azure-cli-0.10.19
/nix/store/09dvhxzs1lxvbhkqgya95sr960cflzh3-node-azure-cli-0.10.19/lib/node_modules/azure-cli/node_modules/kuduscript/bin/kuduscript: interpreter directive changed from "/usr/bin/env node" to "/nix/store/35nhkdm3w7xzqf3ji2wk2s0ljb8wymfn-nodejs-6.14.3/bin/node"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/09dvhxzs1lxvbhkqgya95sr960cflzh3-node-azure-cli-0.10.19...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/09dvhxzs1lxvbhkqgya95sr960cflzh3-node-azure-cli-0.10.19
```
