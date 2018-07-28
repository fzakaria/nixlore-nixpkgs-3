From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 08:35:31 +0000
Message-ID: <44137.c408592512@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408592512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=8d974319-1791-43cc-b2b5-94cab1e7b547)

Attempted: gitAndTools.grv, blsd, expect, time

The following builds were skipped because they don't evaluate on aarch64-linux: julia_05, (I, julia, to, out...)

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/6g6gpcbvclmgxs9344lyddf55qkg7sak-libgit2-0.27.3.drv
  /nix/store/7bimwfw0i7m6g0mns3r841yx9853r3xa-source.drv
  /nix/store/mgfxj71xfqfjd7fgq84rizk4an3m1a2s-blsd-2017-07-27.drv
  /nix/store/ql2prgj0lixxfjrnsfqrf3ji40hj4x85-grv-0.2.0.drv
waiting for locks or build slots...
/nix/store/s4z26mcr5iskx1dllh8b65zfapgrq321-grv-0.2.0-bin
/nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin
/nix/store/212w3rrw2ng9hhlzn3kvaqmrw5365i44-expect-5.45.4
/nix/store/mgik9421l1nwgw3i1i1gnzizqqvmq9bg-time-1.9
```
