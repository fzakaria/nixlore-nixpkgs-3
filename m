From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/88] Get rid of 2 unneeded packages
Date: Thu, 05 Jul 2018 21:57:27 +0000
Message-ID: <43088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43088
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This gets rid of two packages we have that we can do in other places:

- lessc - is available in nodePackages
- xxd - move it to unixtools

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43088
base-commit: f513d580b06c37ef516a9af18f68b7567e6a05fe
