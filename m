From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage /nix/store with root only permissions
Date: Thu, 12 Apr 2018 11:03:28 +0000
Message-ID: <38835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38835
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store` in the result image has permissions `rw- --- ---`. However the files inside `/nix/store` have correct permissions.

This makes impossible to use the store as a normal user.

This is probably related to #34137

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38835
