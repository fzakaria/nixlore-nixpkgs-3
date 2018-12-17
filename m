From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metrics job: requiring more RAM now
Date: Mon, 17 Dec 2018 14:13:53 +0000
Message-ID: <52436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requirements have been [creeping up](https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nix-env.qaDrvAggressive.maxresident), and in the past couple of weeks it started to fail often due to the machine for running metrics having only 4 GiB RAM.

I see no sharp change, so I'll assume it's just due to the rising number of packages and I will simply increase the machine's RAM to 6 GiB.  (It's my `t2a` that's dedicated to the metrics job.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52436
