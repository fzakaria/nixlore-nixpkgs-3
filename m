From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for 2D monitor layouts
Date: Sat, 09 Dec 2017 16:41:13 +0000
Message-ID: <32514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32514
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syntax of `services.xserver.xrandrHeads` should be extended to allow lists of lists, to support multihead setups that are arranged in two dimensions. For example, a setting of `xrandrHeads = [["DP-0" "DP-2"] ["DP-4" "DP-6"]];` should lead to DP-2 being positioned to the right of DP-0, DP-4 being positioned *below* DP-0, and DP-6 being positioned to the right of DP-4 and below DP-2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32514
