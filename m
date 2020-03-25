From: "Sergey Lukjanov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 2.16.0 -> 2.17.1
Date: Wed, 25 Mar 2020 19:37:35 +0000
Message-ID: <83371.patch.f5f98920f78e@nixpkgs.nixlore.dev>
In-Reply-To: <83371@nixpkgs.nixlore.dev>
References: <83371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83371/commits/f5f98920f78eff8df6e8efb7b09255d8b9cb0b1d
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/monitoring/prometheus/default.nix |    4 +-
 .../monitoring/prometheus/webui-package.json  |    3 +-
 .../monitoring/prometheus/webui-yarndeps.nix  | 3896 +++++++++--------
 3 files changed, 2088 insertions(+), 1815 deletions(-)

[nixlore: this patch is 291266 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui-package.json b/pkgs/servers/monitoring/prometheus/webui-package.json
diff --git a/pkgs/servers/monitoring/prometheus/webui-yarndeps.nix b/pkgs/servers/monitoring/prometheus/webui-yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5f98920f78eff8df6e8efb7b09255d8b9cb0b1d.patch
