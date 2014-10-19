From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Sun, 19 Oct 2014 17:50:57 +0000
Message-ID: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is made to bootstrap a variant of NixOS, which is dedicated at managing the home directory of users.  This new project is called NixUP (Nix User Profile), and the goals are the following:
- [✓] Generate an activation script.
- [✓] Abstract the creation of resource files. (similar to environment.etc)
- [✓] Option to list installed packages. (similar to system.packages)
- [✗] Command line tool to manage profiles generations and updates.  (similar to nixos-rebuild)
- [✗] Command line tool to write / read option definition without using an editor.  (no legacy yet)
- [✗] Mock compatibility modules to use some NixOS modules in NixUP.
- [✗] Include NixUP modules as submodules of NixOS option `users.extraUser.<name?>`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4594
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
