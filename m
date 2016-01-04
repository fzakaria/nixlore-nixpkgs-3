From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Mon, 04 Jan 2016 14:54:40 +0000
Message-ID: <11865.c168697906@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-168697906
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea what causes this error?

http://hydra.nixos.org/build/29873328/log#line-1262

```
cleaning up
killing backend1 (pid 65)
killing proxy (pid 76)
killing client (pid 87)
killing backend2 (pid 98)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-proxy.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/xfwy21mpamrrlmh8956hfjfv5ryxhr9p-vm-test-run-proxy.drv’/...-vm-test-run-proxy.drv’ failed with exit code 255
```
