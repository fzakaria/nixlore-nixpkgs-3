From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: set mime-type in desktop entry
Date: Sun, 25 Jan 2015 20:46:01 +0000
Message-ID: <5963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5963
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop entry created by `wrapFirefox` didn't set the MIME type. I copied the list of MIME types from the Chromium wrapper; they looked equally applicable.

@edolstra As the maintainer of Firefox, does this look OK to you?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5963
base-commit: 8408136da7bec07a17f8cf0760f9162df8041e4e
