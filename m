From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing NixOS to replace Ubuntu
Date: Thu, 05 Oct 2017 09:22:44 +0000
Message-ID: <30119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30119
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The installer doesn't have a separate section for what happens when installing NixOS 17.03 on media already containing another operating system installation. 

It so happens that I have a partially broken Ubuntu 16.04 installation and I determined that it will take more effort to keep it alive than to install NixOS, but only if I know the installer won't touch data on /home and just to be sure I would like to know exactly what direct directories below the root directory / it touches. All filesystems on all partitions are ext4. 

I also am aware of nixpart, nix-infect and other incomplete solutions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30119
