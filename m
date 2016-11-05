From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There should be an easy method to add extra kernel config in your configuration.nix file.
Date: Sat, 05 Nov 2016 14:46:14 +0000
Message-ID: <20187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20187
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soooo... It seems that the kernels are built without taking into consideration system.requiredKernelConfig. If I have a package which requires a certain non-standard kernel feature to be enabled, or want to disable unnecessary features for size/performance/security in my configuration.nix, I should be able to do it in a nice way.

Related to PR "[WIP] linux: translate kernel config to structured config" #12158

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20187
