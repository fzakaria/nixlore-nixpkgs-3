From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pianobar: update to pianobar-2014.09.28
Date: Sat, 10 Jan 2015 21:47:59 +0000
Message-ID: <5700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5700
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libmad and faad have been dropped for libav
- CC is exported since pianobar forces CC=c99 else
- add myself to maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5700
base-commit: 0a80cf9e51e247507d431b78ada4511c434df374
