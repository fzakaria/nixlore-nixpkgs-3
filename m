From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.tracker-miners: GStreamer extractor doesn't work
Date: Thu, 26 Apr 2018 11:37:23 +0000
Message-ID: <39545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39545
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might need to add `gst-plugins-good` to `buildInputs` in order to make that work.

/cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39545
