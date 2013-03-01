From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gstreamer-1.0.5
Date: Fri, 01 Mar 2013 09:22:50 +0000
Message-ID: <348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update gstreamer (and gst_plugin*) to 1.0.5. 
upstream renamed gst-ffmpeg to gst-libav 
fix `GST_PLUGIN_PATH` to point to new gstreamer plugin directory

WARNING: this breaks `modules/services/x11/desktop-managers/kde4.nix` in the nixos repostiory. I'll send another pull request for that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348
base-commit: 097705cd86ade9077673b8d9358f85cab7867137
