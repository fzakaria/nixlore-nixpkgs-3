From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Jekyll
Date: Sat, 16 May 2015 17:57:03 +0000
Message-ID: <7856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7856
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the `jekyll` static site generator. My understanding is that it used to be included in 14.10 but got dropped in relations to `rubyLibs`. I used the `bundix` tool to generate `gemset.nix` as per documentation.

As `jekyll listen --watch` fails with MRI ruby 1.9, I chose a 2.1 version of ruby instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7856
base-commit: 1e7709458df9385a62fbcfab9ea46ccb11360943
