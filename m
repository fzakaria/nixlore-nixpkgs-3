From: "urv" <urv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autofs: upgrade 5.0.5 -> 5.0.8
Date: Thu, 21 Nov 2013 20:53:03 +0000
Message-ID: <1264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1264
X-GitHub-Login: urv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upstream: patches have been moved into the patches-5.0.x directory
- disable autofs preparing and then moving mount points
  
  "With the introduction of systemd the root filesystem is now usually
  marked as shared instead of private as part of the systemd sandbox
  functionality. As a consequence moving a mount from one mount point to
  another is not allowed."

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1264
base-commit: f77073929004259b229e178168d025417a20a508
