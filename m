From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 3.0.6 -> 3.1
Date: Thu, 21 Mar 2019 17:34:35 +0000
Message-ID: <58029.c475330164@nixpkgs.nixlore.dev>
In-Reply-To: <58029@nixpkgs.nixlore.dev>
References: <58029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58029#issuecomment-475330164
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the PR with nix-review and get 

```
builder for '/nix/store/md5wmgwbyradx0jbb67bl67z7qrxnb0w-godot-3.1.drv' failed with exit code 2; last 8 log lines:
  unpacking sources
  unpacking source archive /nix/store/babbqrsgdig50ddxwb9mqr2rh5x9pcb3-source
  source root is source
  patching sources
  applying patch /nix/store/sh1yzanh647zbr7jcbw0wd3g1drdrbpp-pkg_config_additions.patch
  patching file platform/x11/detect.py
  patch: **** malformed patch at line 14: @@ -264,7 +270,7 @@ def configure(env):
cannot build derivation '/nix/store/lx75f4bsjig5i9j4nnxaia9ldaladxa8-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 5 copied (10.1 MiB), 1.8 MiB DL]
error: build of '/nix/store/lx75f4bsjig5i9j4nnxaia9ldaladxa8-env.drv' failed
```
