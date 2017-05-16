From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice could not open links in spreadsheet
Date: Tue, 16 May 2017 14:49:52 +0000
Message-ID: <25831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25831
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When user control-clicks on link embedded in cell nothing happens, and `sh: /usr/bin/xdg-open: No such file or directory` gets printed in console.


### Steps to reproduce
Create a cell with web link in libre office calc and try to open the link.


## Technical details

* System: 17.03.1152.22da5d0246
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1152.22da5d0246
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25831
