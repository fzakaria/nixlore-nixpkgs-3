From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Preview: add NixOS modules for OpenStack Nova, Keystone, Neutron, Glance
Date: Thu, 05 Nov 2015 18:46:49 +0000
Message-ID: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a preview, I've written most basic NixOS modules that start necessary daemons.

I'm now working on making them customizable (currently everything is hardcoded).
### TODO
- [ ] split compute node from master
- [ ] unhardcode passwords, etc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10839
base-commit: 9405b1f497be71fbf1ea153ca9fb5446213d99eb
