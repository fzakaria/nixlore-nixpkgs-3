From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtkpod: 2.1.4 -> 2.1.5
Date: Tue, 11 Aug 2015 14:26:02 +0000
Message-ID: <9201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9201
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some issues with libanjuta. The previous version spitted out hundrets
of error messages whenever gtkpod changed the progressbar. This issue is fixed
in 2.1.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9201
base-commit: 18b2a21583fe7c7025f9caec0b4348e203535a0e
