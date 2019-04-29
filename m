From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django-picklefield br0ken
Date: Mon, 29 Apr 2019 13:45:50 +0000
Message-ID: <60424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60424
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`django-picklefield` lacks some dependencies, at least `django`:

CC @FRidh

### Steps to reproduce

`nix-build -A python35Packages.django-picklefield` on cf3e277dd0bd710af0df667e9364f4bd80c72713

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60424
