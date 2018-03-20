From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.postgrest broken
Date: Tue, 20 Mar 2018 12:38:41 +0000
Message-ID: <37442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Some dependencies did not build due to outdated test dependencies and I fixed it in 47bbd819c78, Tests of critbit are failing for some other reason, though, and even if I disable them, postgrest will not build due to outdated dependencies. Jailbreaking does not help – the version bounds seem to be there for a reason.

nixpkgs 47bbd819c78b6966165b5a35050191e5700e8460

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37442
