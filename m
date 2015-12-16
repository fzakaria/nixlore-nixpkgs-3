From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 42.0 -> 43.0
Date: Wed, 16 Dec 2015 01:01:22 +0000
Message-ID: <11758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11758
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Various security fixes 
- Private Browsing with Tracking Protection offers choice of blocking additional trackers
- Improved API support for m4v video playback
- Users can choose search suggestions from the Awesome Bar
- Subresource integrity allows developers to make their sites more secure
- Unsigned add-ons won’t install and will be disabled by default

https://www.mozilla.org/en-US/firefox/43.0/releasenotes/
https://blog.mozilla.org/addons/2015/11/19/compatibility-for-firefox-43/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11758
base-commit: 0acc32e8369f55e6a6f68c59cd5187d6cac20112
