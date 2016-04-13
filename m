From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mongodb: fix build (use pcre-cpp instead of pcre)
Date: Wed, 13 Apr 2016 09:45:57 +0000
Message-ID: <14652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14652
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NongoDB was broken by 30845d07d8110c034156407c71d71e22f92d194a as it requires the cxx variant of pcre.
This patch updates the dependencies.

/cc @vcunat, for an example of an application that requires pcre-cpp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14652
base-commit: c7b5cfc7d25eaf058e275f99cc9cb7bc66031dce
