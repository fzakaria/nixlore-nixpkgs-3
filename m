From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel hacking on NixOS?
Date: Fri, 15 Apr 2016 14:48:17 +0000
Message-ID: <14721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14721
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a NixOS newbie question.

I would like to make some experimental changes to the Linux `mlx4` module on my NixOS machine. I am looking for an edit-compile-run workflow where I would build and load (`insmod`) the module. It is important that this would happen directly on the host and not inside a VM.

Can anybody please tell me how to do this? I am hoping that I can do something like `nix-build ... && insmod .../mlx4.ko` but I am not sure how to connect those dots :).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14721
