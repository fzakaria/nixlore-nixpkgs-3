From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Only overwrite container-configuration when --config is specified.
Date: Thu, 05 Jun 2014 16:41:53 +0000
Message-ID: <2836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2836
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fix for #2834 where `nixos-container --update` would always override changes to the containers `configuration.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2836
base-commit: b8af23e4b756f50612695bd5db35eb5e54743ed7
