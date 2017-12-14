From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox out of date on release-17.09; needs newer rust version
Date: Thu, 14 Dec 2017 05:58:52 +0000
Message-ID: <32655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32655
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The latest version of Firefox depends on a newer version of rust, so it is not as easy as usual to bump it on the `release-17.09` channel. See #31706.

Firefox is [currently at version 56.0.2](https://github.com/NixOS/nixpkgs/blob/release-17.09/pkgs/applications/networking/browsers/firefox/packages.nix#L9) in `release-17.09`; lots of security vulnerabilities have been patched in newer versions of firefox.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32655
