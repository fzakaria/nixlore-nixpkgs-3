From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: use machinectl poweroff
Date: Tue, 31 Dec 2019 00:50:54 +0000
Message-ID: <76719.c569838775@nixpkgs.nixlore.dev>
In-Reply-To: <76719@nixpkgs.nixlore.dev>
References: <76719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76719#issuecomment-569838775
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these passed locally, but failed on ofborg:
```
error: build of '/nix/store/81s1hqa1i3l53fq9ls2b1izrc699538w-vm-test-run-containers-hosts.drv', '/nix/store/hnlggxfn5v1h49p9z0i3qbry4mwmxfhd-vm-test-run-containers-macvlans.drv' failed
```
