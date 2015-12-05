From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Sat, 05 Dec 2015 21:03:13 +0000
Message-ID: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plan was just to update pitivi, but as it depends on gstreamer >= 1.6.0 I did both in one go. Also gst-validate had to be added, and pygobject3 needed to be updated for pitivi to be happy.

I've tested pitivi pretty well (so I know it doesn't regress), but I haven't tested any other gstreamer packages yet. (GStreamer documentation says 1.x is compatible/stable, but I don't know...)

CC @iyzsong (gstreamer _and_ pitivi maintainer)

DON'T MERGE YET, SEVERE GSTREAMER PERFORMANCE REGRESSION.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11491
base-commit: 387293f6a91fb970223543825541000effced111
