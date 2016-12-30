From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: font-manager uses 100% CPU/infinite loop
Date: Fri, 30 Dec 2016 10:43:24 +0000
Message-ID: <21522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21522
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Font-manager goes into an infinite loop when one does the following:

### Steps to reproduce
Install font-manager and gnome3.adwaita-icon-theme 
Start font-manager
Resize the left pane by moving the splitter to the right.
Click on Vendor
Click on Google

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21522
