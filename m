From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mopidy: Fix fetching songs over HTTPS
Date: Thu, 07 Jan 2016 15:02:04 +0000
Message-ID: <12206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12206
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gstreamer plugin needs `glib-networking` to support HTTPS. Refactored to use `wrapGAppsHook` to wrap the `gstreamer` plugins and `glib-networking`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12206
base-commit: b6d84748b913c9ffc9937ec64ca868cffa8797b4
