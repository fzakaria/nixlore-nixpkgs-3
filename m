From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove webkitgtk24x and packages depending on it
Date: Thu, 09 Feb 2017 10:19:13 +0000
Message-ID: <22588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22588
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebkitGTK 2.4 is very old and not maintained upstream anymore. Fedora will remove it after the next stable release branchoff next month and we should follow suit, at least after 17.03 for 17.09.

See https://blogs.gnome.org/mcatanzaro/2017/02/08/an-update-on-webkit-security-updates/ for more details.

List of packages still depending on webkitgtk24x (checked if fixed or removed):

 - [ ] gnome3.bijiben
 - [ ] gnome3.geary
 - [ ] haskellPackages.webkitgtk3
 - [ ] haskellPackages.webkitgtk3-javascriptcore
 - [ ] haskellPackages.websnap
 - [ ] emacs
 - [ ] astroid (https://github.com/astroidmail/astroid/issues/49)
 - [ ] mu
 - [ ] jumanji
 - [ ] liferea

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22588
