From: "andrewrynhard" <andrewrynhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go get x509: failed to load system roots and no roots provided
Date: Sat, 07 Nov 2015 21:28:30 +0000
Message-ID: <10875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10875
X-GitHub-Login: andrewrynhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed go with nix in a nix-shell environment and I am getting errors when using `go get`. As the title explains the error is `x509: failed to load system roots and no roots provided`. I have made sure that the `nix.sh` environment variables are set but still get this error. This is on OS X.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10875
