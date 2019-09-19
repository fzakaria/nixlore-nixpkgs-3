From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unstable channel hasn't updated for 10+ days
Date: Thu, 19 Sep 2019 06:14:30 +0000
Message-ID: <69079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69079
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while since we've had an update of the `nixos-unstable` channel. According to https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents, there have been plenty of problems with Hydra, but the failure of [nixos.tests.containers-imperative.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.containers-imperative.x86_64-linux) seems legit. Does anyone know why that test is broken?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69079
