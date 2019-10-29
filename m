From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unstable system update impossible due to missing remote dependency file
Date: Tue, 29 Oct 2019 12:35:43 +0000
Message-ID: <72247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72247
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
File referenced at the following location went missing, rendering unstable system update impossible if all firmware are required.

https://github.com/NixOS/nixpkgs/blob/69d58ee24506e2b3b5aff347ae3b0791110340ec/pkgs/os-specific/linux/firmware/facetimehd-firmware/default.nix#L13

Looks like Apple did some spring cleaning :/ I have 0 idea on where to fine an alternative link to this file.
@womfoo @grahamc @yegortimoshenko

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72247
