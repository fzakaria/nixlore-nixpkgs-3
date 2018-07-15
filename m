From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python environment with package collisions
Date: Sun, 15 Jul 2018 17:39:46 +0000
Message-ID: <43573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43573
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Is it possible in nix to create a python environment that includes two packages with one pname but different versions? For example I want to have scipy and numpy in my environment, but scipy will have the newest/default version of numpy in propagatedBuildInputs, but in runtime I will see and older version of numpy in my environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43573
