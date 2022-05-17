From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi widevine outdated and/or broken
Date: Tue, 17 May 2022 15:09:54 +0000
Message-ID: <82469.c1128991410@nixpkgs.nixlore.dev>
In-Reply-To: <82469@nixpkgs.nixlore.dev>
References: <82469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82469#issuecomment-1128991410
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is relevant, though vivaldi-widevine seems to be broken for now:

```
error: hash mismatch in fixed-output derivation '/nix/store/wlyrs5f0lj05n33d3rfpmysbp31cllip-4.10.2449.0-linux-x64.zip.drv':
         specified: sha256-XZuXK3NCfqbaQ1tuMOXj/U4yJC18futqo1WjuMqMrRA=
            got:    sha256-vsr6eymKqU2Y6HM4DPHnUfVkB2BQ1HSSWvk1tNhUA5Y=
error: 1 dependencies of derivation '/nix/store/4ldxyq0bd8abl98mjc0rf2chwhis4p1s-widevine-4.10.2449.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dq9aayzx2i0ajnxr672qkqjxpp12dcl-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-amdvlk-2022.Q2.1.drv-0/amdvlk-src/drivers/llvm-project/llvm/test/CodeGen/VE/VELIntrinsics': Directory not empty
error: 1 dependencies of derivation '/nix/store/3nx96hy75q8h1r9v6xr6myqmf08im6z8-nixos-system-pavel-nix-22.05.20220517.7502133.drv' failed to build
```
