From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Post-closure-size glibc question
Date: Wed, 13 Apr 2016 11:23:13 +0000
Message-ID: <14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14655
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fixing several things here and there after our Big Merge. When I've tried to run `nix-build -A glibc` it reported only one output, `-dev`. After some head-scratching I've tried `nix-build -A glibc.out` and guessed correctly -- it got me what I wanted. Why doesn't `nix-build` make symlinks for all outputs in this case?

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14655
