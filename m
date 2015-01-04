From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add test-kitchen gem, with plugins for Ansible and Vagrant
Date: Sun, 04 Jan 2015 01:12:59 +0000
Message-ID: <5567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5567
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test-kitchen is a harness for testing Configuration Management code, see http://kitchen.ci/

I added it by generating a temporary file with gem-nix, and copying the related parts over (otherwise it wanted to upgrade a good part of the generated.nix) - I hope this is the right way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5567
base-commit: 6b8b0fd544ee7b72da7c89151f5e5cff826ebc8a
