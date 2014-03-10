From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for running nixos tests in containers, instead of VM
Date: Mon, 10 Mar 2014 23:47:05 +0000
Message-ID: <1916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1916
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running tests in containers would be much faster than running in VMs. This is not for everything, but should work just fine for most of the services. systemd-nspawn could be used for containers. If this would be supported i would be more eager to write tests.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1916
