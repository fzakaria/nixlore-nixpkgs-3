From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-containers: add support for creating containers by specifing nixos file
Date: Fri, 25 Apr 2014 07:54:02 +0000
Message-ID: <2385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2385
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the only way to create nixos containers are by specifing a string, which is not very usefull if i want to test my deployment configurations. It would be great if i could specify configuration file that would get built. Also there should be an option to make rebuilts of containers outside of containers. I manage all of my machines using nixops and don't want to rely on nixos-rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2385
