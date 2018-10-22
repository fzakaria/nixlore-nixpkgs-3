From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel 4.19
Date: Mon, 22 Oct 2018 13:45:52 +0000
Message-ID: <48828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48828
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added the kernel version 4.19 in 2bb68c7017a105c0c1e4d6460c8a625dc7ac92cf.

Since 4.19 is meant to become the next LTS kernel.
Because of this, we should keep track of the breakage the above commit causes to kernel modules etc.
I highly encourage testing with 4.19 and reporting back here.

Edit: Just updated my [P320 ThinkStation](https://github.com/NeQuissimus/DevSetup/blob/master/p320.nix) and everything looks good.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48828
