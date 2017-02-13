From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: --backend webengine does not work
Date: Mon, 13 Feb 2017 17:19:52 +0000
Message-ID: <22753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22753
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The QtWebEngine backend does not seem to be built. Happens on nixos-unstable channel too.

### Steps to reproduce

Launch qutebrowser with `qutebrowser --backend webengine`

## Technical details

* System: 16.09.1647.ff7777b (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1647.ff7777b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22753
