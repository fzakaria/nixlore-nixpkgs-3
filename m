From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Hydra] trunk-combined fails to evaluate
Date: Thu, 10 Jan 2019 12:33:49 +0000
Message-ID: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

trunk-combined have failed to run since 2019-01-05: https://hydra.nixos.org/jobset/nixos/trunk-combined

> restarting hydra-eval-jobs after job 'nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux' because heap size is at 11526012928 bytes
error: getting status of '/nix/store/wgn6nss0qir9vf7m398pq3yijcq40lk6-source/nixos/tests/tests': No such file or directory

I'm unable to reproduce locally (`nix-build nixos/release-combined.nix`).

Not sure if this is the aarch64 thing coming back @samueldr ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53751
