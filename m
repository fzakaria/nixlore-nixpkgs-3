From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos-option] attribute origin per list item
Date: Sat, 07 Sep 2019 00:42:05 +0000
Message-ID: <68239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68239
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when I run `nixos-option` on a list option, such as `environment.pathsToLink`, I get a list of values and a list of files the option is defined by.

It would be nice if we could have a more detailed view, where each list item from the value would show its origin separately.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68239
