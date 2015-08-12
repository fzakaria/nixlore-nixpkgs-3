From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keychain: support Darwin as a platform
Date: Wed, 12 Aug 2015 14:35:59 +0000
Message-ID: <9220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9220
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change provides support for Darwin as a platform by making the
`procps` parameter optional. If the platform is linux, then
`procps`/bin is added to the wrapped keychain's PATH, else not.

Tested on:
- [X] darwin (OS X 10.10.3)
- [X] linux

edit: update tested platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9220
base-commit: 43d5ab09266c8cef96b35ddd7bbedc939428062f
