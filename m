From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh client: remove DSA key support
Date: Wed, 03 Jan 2018 17:49:11 +0000
Message-ID: <33381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33381
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ssh.nix#L192-L194

ssh-dss was deprecated in 2015. Server support was removed in 17.03. It might be time to remove them client-side, and also from examples.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33381
