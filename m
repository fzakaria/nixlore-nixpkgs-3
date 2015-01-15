From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prefetch-scripts: improve purity
Date: Thu, 15 Jan 2015 02:28:49 +0000
Message-ID: <5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5779
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set HOME to /homeless-shelter to prevent things like git hooks from
running.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5779
base-commit: e38c351f2b06f866537a3d584d1f9b95bdf25a0e
