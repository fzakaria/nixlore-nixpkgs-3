From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: facette: make building without internet connection possible
Date: Mon, 20 Aug 2018 14:13:57 +0000
Message-ID: <45382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45382
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and remove broken=true

Npm tries to downloads some packages to build the frontend.
Solution: fetch the compiled assets from the releases

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45382
