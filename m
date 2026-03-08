From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dotnet-sdk: add workload data for 10.0 and 11.0
Date: Sun, 08 Mar 2026 21:25:31 +0000
Message-ID: <498033.patch.2124c402bf0a@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033/commits/2124c402bf0a26baef24551b094543721966d96e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/workloads/10.0.nix       | 2981 ++++++++++++++
 .../compilers/dotnet/workloads/11.0.nix       | 3421 +++++++++++++++++
 2 files changed, 6402 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/workloads/10.0.nix
 create mode 100644 pkgs/development/compilers/dotnet/workloads/11.0.nix

[nixlore: this patch is 361757 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/dotnet/workloads/10.0.nix b/pkgs/development/compilers/dotnet/workloads/10.0.nix
diff --git a/pkgs/development/compilers/dotnet/workloads/11.0.nix b/pkgs/development/compilers/dotnet/workloads/11.0.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2124c402bf0a26baef24551b094543721966d96e.patch
