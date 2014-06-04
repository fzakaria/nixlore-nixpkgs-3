From: "pjotrp" <pjotrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-1.7 wants to install in /etc
Date: Wed, 04 Jun 2014 10:28:55 +0000
Message-ID: <2824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2824
X-GitHub-Login: pjotrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my quest for a nix-no-root I get:

...
INST   /home/cog/pprins/nix/store/zcldwb80nnxy054a2zzfzksplygyz4db-nix-1.7/lib/perl5/site_perl/5.16.3/x86_64-linux-thread-multi/Nix/Crypto.pm
building /etc/profile.d/nix.sh
  INST   /etc/profile.d/nix.sh
install: cannot create regular file '/etc/profile.d/nix.sh': Permission denied

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2824
