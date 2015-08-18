From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 39.0.3 -> 40.0.2, thunderbird-bin: 38.1.0 -> 38.2.0
Date: Tue, 18 Aug 2015 11:41:37 +0000
Message-ID: <9322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9322
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu 
# Firefox 40.0.2
- Various security fixes
- Added protection against unwanted software downloads
- User can receive suggested tiles in the new tab page based on categories Firefox matches to browsing history (en-US only).
- Hello allows adding a link to conversations to provide context on what the conversation will be about
- New style for add-on manager based on the in-content preferences style
- Improved scrolling, graphics, and video playback performance with off main thread compositing (GNU/Linux only)

https://www.mozilla.org/en-US/firefox/40.0/releasenotes/
https://www.mozilla.org/en-US/firefox/40.0.2/releasenotes/
# Thunderbird 38.2.0
- Hardware acceleration is now disabled by default to avoid crashing Thunderbird
- A few bugs have been fixed to avoid crashing Thunderbird

https://www.mozilla.org/en-US/thunderbird/38.2.0/releasenotes/

---

I have tested them on x86_64.

Changed download URLs to more appropriate URLs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9322
base-commit: 1f2eef5ae96169780e3ebe4fcebcafecf5e06dfe
