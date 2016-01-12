From: "fowlay" <fowlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Tue, 12 Jan 2016 14:34:34 +0000
Message-ID: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335
X-GitHub-Login: fowlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing 'emacs' and launching 'emacs' a "warnings" buffer is shown, saying

Error (initialization): User xyz has no home directory

I am using Nix packages as single-user with a writable /nix/store. My channel is nixos-15.09. The Emacs version is reported as "GNU Emacs 24.5.2 (x86_64-unknown-linux-gnu, GTK+ Version 2.24.28) of 2016-01-07 on localhost" when I do 'Alt-X emacs-version'. My host OS is Xubuntu 14.04.3 LTS.

There is nothing special with my home directory, it is /home/xyz and HOME is set in the environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12335
