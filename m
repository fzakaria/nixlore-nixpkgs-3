From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq: install launchd plist on darwin
Date: Tue, 07 Mar 2017 01:57:00 +0000
Message-ID: <23578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23578
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just a static file in the `contrib` folder of the project's source, added as an output in `System/Library/LaunchDaemons` (I copied this from a few other packages), with its path corrected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23578
base-commit: 1fb6fc28cf9d20a6ba95b2a7e23eb4481c1636d3
