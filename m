From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit and other should raise and error if no sha256 or similar was specified
Date: Mon, 28 Oct 2013 19:56:25 +0000
Message-ID: <1140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1140
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the error of the function may mask the real source of the problem (that is, no hash specified)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1140
