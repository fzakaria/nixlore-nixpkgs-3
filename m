From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xbmc: Desktop file not picked up due to wrapper.
Date: Sun, 02 Nov 2014 09:49:59 +0000
Message-ID: <4777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4777
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit 9d4e344b460935cbdb569f137431b63be322fa28 introduces a regression. Due to a wrapper on top of the base xmbc package, the .desktop file is not picked up by the DE if on has xmbc installed in the profile.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4777
