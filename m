From: "elaOnMars" <elaOnMars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding a deprecated notice to libgnome-keyring-X to the "Long description"
Date: Sat, 19 May 2018 10:52:31 +0000
Message-ID: <40764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40764
X-GitHub-Login: elaOnMars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
libgnome-keyring [1] is horrible deprecated.
But it is not mentioned in the package descriptions [2] 

libgnome-keyring could be replaced with libsecret. [3]

Because some applications still require this library it should 
not be removed but adding a notice would be helpfull.


### Steps to reproduce



## Technical details
[1] https://github.com/GNOME/libgnome-keyring [updated]
[2] https://nixos.org/nixos/packages.html#libgnome-keyring
[3] https://nixos.org/nixos/packages.html#libsecret

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40764
