From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add curlOpts to fetchurl
Date: Wed, 15 May 2013 10:07:52 +0000
Message-ID: <535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the derivation can change curl options while downloading stuff.  E.g. to provide custom passwords in private nix deployments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535
base-commit: 951f5be7d9fede86904047e9922c9c4517b5ce18
