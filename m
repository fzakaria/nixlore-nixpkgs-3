From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] adding jupterlab extensions
Date: Mon, 05 Nov 2018 22:54:41 +0000
Message-ID: <49807.patch.8a6f1b2356f6@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/8a6f1b2356f6658508342d04d9c8f9328547488b
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extensions:
 - ipyvolume
 - @jupyter-widgets/jupyterlab-manager
 - @jupyterlab/fasta-extension
 - @jupyterlab/geojson-extension
 - @jupyterlab/git
 - @jupyterlab/hub-extension
 - @jupyterlab/katex-extension
 - @jupyterlab/latex
 - @jupyterlab/mathjax3-extension
 - @jupyterlab/plotly-extension
 - @jupyterlab/toc
 - @jupyterlab/vega2-extension
 - @jupyterlab/vega3-extension
 - @jupyterlab/xkcd-extension
 - jupyter-leaflet
 - jupyter-matplotlib
 - jupyter-threejs
 - jupyter-webrtc
 - jupyterlab-datawidgets
 - jupyterlab-drawio
---
 .../node-packages/node-packages-v10.json      |   21 +
 .../node-packages/node-packages-v10.nix       | 9575 ++++++++++++++++-
 2 files changed, 9035 insertions(+), 561 deletions(-)

[nixlore: this patch is 434237 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8a6f1b2356f6658508342d04d9c8f9328547488b.patch
