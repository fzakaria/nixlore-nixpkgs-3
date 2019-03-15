From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: telepresence doesn't build due to fuse dependency
Date: Fri, 15 Mar 2019 06:08:21 +0000
Message-ID: <57680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57680
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Like #36346, telepresence doesn't build on darwin due to the `sshfs-fuse` dependency. Presumably, this could be resolved if we could package osxfuse. 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57680
