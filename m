From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove empty nix file
Date: Fri, 30 Aug 2019 22:01:33 +0000
Message-ID: <67796.patch.80a398815020@nixpkgs.nixlore.dev>
In-Reply-To: <67796@nixpkgs.nixlore.dev>
References: <67796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67796/commits/80a3988150200da2839716dde04f728562930dec
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix repl hangs when evaluating empty files.

    find -name "*.nix" -empty -delete
---
 pkgs/development/interpreters/lua-5/build-rocks.nix    | 0
 pkgs/development/interpreters/lua-5/build-rockspec.nix | 0
 2 files changed, 0 insertions(+), 0 deletions(-)
 delete mode 100644 pkgs/development/interpreters/lua-5/build-rocks.nix
 delete mode 100644 pkgs/development/interpreters/lua-5/build-rockspec.nix

diff --git a/pkgs/development/interpreters/lua-5/build-rocks.nix b/pkgs/development/interpreters/lua-5/build-rocks.nix
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/development/interpreters/lua-5/build-rockspec.nix b/pkgs/development/interpreters/lua-5/build-rockspec.nix
deleted file mode 100644
index e69de29bb2d1..000000000000
