From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] suitesparse: build dylibs on darwin
Date: Sun, 13 Mar 2016 08:15:29 +0000
Message-ID: <13879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13879
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:

Built on platform: OSX
###### More

Makes the shared libraries usable on darwin so that, e.g., the Julia
compiler may be built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13879
base-commit: 2d01e94f2e772c7ed587b188cf98369526b409fa
