From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rkt: v0.10.0 -> 0.11.0
Date: Tue, 17 Nov 2015 11:47:25 +0000
Message-ID: <11089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11089
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also prepare to support multiple stage1 flavors.
The 'host' flavor would be preferred to reuse systemd components instead
of downloading/unpacking/processing a CoreOS PXE image.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11089
base-commit: 242914358e083991512f3edbaa2ef2616c552eee
