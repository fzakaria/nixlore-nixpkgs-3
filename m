From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: call library bindings via `python-packages.nix`
Date: Mon, 17 Oct 2016 20:29:00 +0000
Message-ID: <19631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19631
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many libraries come with Python bindings, and some put the bindings in a separate output. Thus far all libraries were built with Python 2. We're now migrating to Python 3, however, many libraries don't support Python 3. Dependents need bindings that are build for the same Python version. 
## Proposal

Make the bindings available via `python-packages.nix`. This way we can assure packages use bindings for the right Python version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19631
