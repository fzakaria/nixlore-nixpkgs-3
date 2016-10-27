From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.6 -> 5.1.8 for many CVEs:
Date: Thu, 27 Oct 2016 14:23:11 +0000
Message-ID: <19887.c256655911@nixpkgs.nixlore.dev>
In-Reply-To: <19887@nixpkgs.nixlore.dev>
References: <19887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19887#issuecomment-256655911
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible this broke the tests?
https://hydra.nixos.org/build/42818365

```
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing machine (pid 519)
vde_switch: EOF on stdin, cleaning up and exiting
builder for ‘/nix/store/q24jbj95njqq5xh0624skggklpn4nkcx-vm-test-run-installer-simple.drv’ failed with exit code 4
```
