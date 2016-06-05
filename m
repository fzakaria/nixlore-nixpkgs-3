From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: System configuration
Date: Sun, 05 Jun 2016 14:46:33 +0000
Message-ID: <16000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16000
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know there is Nix, NixOps, and NixOS. Let's say I wanted to control the permissions of all the created users by using ACLs, or I wanted `$HOME/mydir` to exist for all users (typically something done with tools like Puppet, Chef, etc.) or I wanted to do a checkout of some Mercurial repository as part of a nix-rebuild switch. How can that be controlled?  

It appears the language simply isn't there to express these things or am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16000
