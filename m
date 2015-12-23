From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Rename NixOS option names: 'host' to 'listenAddress'
Date: Wed, 23 Dec 2015 23:44:21 +0000
Message-ID: <11920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11920
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea to do this kind of renaming came from discussion in https://github.com/NixOS/nixpkgs/pull/11897. (Basically, listenAddress is a more descriptive name.)

I initially felt it was a quite good idea, but now I'm not _that_ enthusiastic. Several programs refer to their listen address as "host" anyway (so I do see why our modules often use "host"). I'm not sure if this PR falls into the bikeshed category or not, but the job is done and here it is :-D

WARNING: Only eval checked. I cannot guarantee that I didn't make a typo or forgot to update a dependent module (if such module(s) exist in the set I'm touching).

CC @garbas.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11920
base-commit: b2d0886b37bc7a927c98a15430b3be3cbc4f81f7
