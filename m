From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix haskell-ng on darwin
Date: Tue, 13 Jan 2015 16:57:29 +0000
Message-ID: <5746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5746
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti haskell-ng doesn't work out of the box in our upcoming darwin stdenv, these two changes fix the issues that I've run into so far.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5746
base-commit: f64c3ce18dc589ee45bd74749b4abde29cb5342d
