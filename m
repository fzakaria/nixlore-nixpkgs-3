From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstreamer: Plugins are not found
Date: Fri, 23 Oct 2015 12:36:54 +0000
Message-ID: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing `gstreamer` and `gst_plugins_good` running `gst-inspect-0.10` doesn't show the additional plugins.

Anyway, one can set `GST_PLUGIN_PATH` to e.g. `$HOME/.nix-profile/lib/gstreamer-0.10` and the plugins are properly loaded.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10559
