From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 38.0.5 -> 39.0
Date: Fri, 03 Jul 2015 12:37:57 +0000
Message-ID: <8618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8618
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Various security fixes
- Share Hello URLs with social networks
- Support for 'switch' role in ARIA 1.1 (web accessibility)
- SafeBrowsing malware detection lookups enabled for downloads (Mac OS X and Linux)
- Support for new Unicode 8.0 skin tone emoji
- Removed support for insecure SSLv3 for network communications
- Disable use of RC4 except for temporarily whitelisted hosts

https://www.mozilla.org/en-US/firefox/39.0/releasenotes/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8618
base-commit: 1fd18a0d86dfdad497a7d8dd61c97a5a1b9f13e4
