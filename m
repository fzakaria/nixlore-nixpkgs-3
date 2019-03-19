From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ngrok-2: Standardize update script
Date: Tue, 19 Mar 2019 10:06:41 +0000
Message-ID: <57898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57898
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ngrok-2 has a new update script, but it doesn't follow the standarized(?) format with `passthru.updateScript`.

https://github.com/NixOS/nixpkgs/pull/57536#issuecomment-474227809

> It might be possible to use the more standardized(?) update script that some other packages are also using.

## Technical details

Example:

https://github.com/nixos/nixpkgs/blob/136126ceaeb8cc21166a0f76c05aaaeb4ff1755a/pkgs/applications/networking/browsers/firefox-bin/default.nix#L194-L200

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57898
