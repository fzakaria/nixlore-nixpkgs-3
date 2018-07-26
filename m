From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Thu, 26 Jul 2018 18:04:36 +0000
Message-ID: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on a web app project that is deployed to a NixOS server. Our deployment consists of running `nixos-rebuild --target-host` to push things to the server.

The problem is, `nixos-rebuild` is only available on NixOS proper, not on the standalone nix distribution. I had to deal with some grumpy people when I explained that they needed to get themselves a NixOS VM in order to run deployments.

I don't think there's anything preventing at least the `--target-host` part of `nix-rebuild` being available as part of the standard nix distribution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44135
