From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add package "fira-mono"
Date: Fri, 10 Apr 2015 20:40:33 +0000
Message-ID: <7312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7312
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the monospace fonts in the Fira font family is not actually in the "fira" package. So add a new package for the monospace fonts. I did not add this to the old "fira" package since the versioning is different.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7312
base-commit: c910d4df5c282e51d287fad3ac251d1c3e399729
