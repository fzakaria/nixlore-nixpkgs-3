From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_plugins_good doesn't have libsoup support
Date: Tue, 13 Jan 2015 21:29:40 +0000
Message-ID: <5749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5749
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like libsoup is not added to the `PKG_CONFIG_PATH` during the build. How are paths put on there usually?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5749
