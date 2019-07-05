From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser: install fails due to missing noscript xpi
Date: Fri, 05 Jul 2019 23:13:01 +0000
Message-ID: <64360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64360
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The noscript xpi is failing to download from the mirror (informaction).


### Steps to reproduce
`nix-shell -p tor-browser-bundle`


## Workaround
I don't know if there's a more reliable mirror available, but as a workaround I used nix-prefetch-url to get the file 'noscript-8.1.2.xpi' from some website ( https://legacycollector.org/firefox-addons/722/index.html ) and it passed hash check.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64360
