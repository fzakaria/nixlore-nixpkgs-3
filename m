From: "deech" <deech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blank root password doesn't allow unlocking on Graphical Install
Date: Sun, 05 Nov 2017 01:00:54 +0000
Message-ID: <31266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31266
X-GitHub-Login: deech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The KDE environment in the Graphical ISO by default locks the screen after some period of inactivity and the password prompt doesn't allow a blank password so there's no way of unlocking it.


### Steps to reproduce
Boot to the KDE environment using a Live Image and let it sit idle for a while and try unlocking.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31266
