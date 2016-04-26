From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Python: autogenerate PyPI source data (2)
Date: Tue, 26 Apr 2016 13:19:57 +0000
Message-ID: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative to #14927. Here we use a separate function.

Getting rid of the urls is possible since #15001.

cc @domenkozar 

(I also would like to get rid of `buildPythonApplication` again and instead introduce an option like `kind ? "library"` with options `[ "application" "library" ]` or else `application ? false` since I don't foresee any other types than applications and libraries that are relevant.
)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15007
base-commit: 97abaab90cfeb5f719e47992e544e1790cf318c8
