From: "bawolk" <bawolk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim segfaults when executing python command
Date: Tue, 23 Dec 2014 23:04:29 +0000
Message-ID: <5457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5457
X-GitHub-Login: bawolk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing  python and vim_configrable via
$ nix-env -iA nixos.pkgs.pythonFull
$ nix-env -iA nixos.pkgs.vimNox

I ran
$ vim
which seemed functional until I tried the command
:python print "Hi"
which immediatelty segfaulted

[bruce@nixos:~]$ vim
Vim: Caught deadly signal SEGV
Vim: Finished.
Segmentation fault

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5457
