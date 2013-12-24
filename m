From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change pmount download address and add platforms
Date: Tue, 24 Dec 2013 08:25:33 +0000
Message-ID: <1406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1406
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL change is needed as alioth.debian.org is forcing HTTPS with CA we don't recognize.
Or would it be better to package the Debian's certificate?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1406
base-commit: a4462d9a032c6022b09039b71105a3ecb17295a6
