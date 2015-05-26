From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VMWare tools doesn't support shared folders
Date: Tue, 26 May 2015 00:14:48 +0000
Message-ID: <7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7995
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/7829 is a great first step towards getting that, but upon further inspection, it appears to disable building the associated kernel module, which I think is what's needed to use `mount.vmhgfs` properly.

Mostly just putting this here to track that it's unsupported. Great work on the original issue!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7995
