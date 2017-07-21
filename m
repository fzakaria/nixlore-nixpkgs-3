From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Testing for nixpkgs-stable?
Date: Fri, 21 Jul 2017 17:59:41 +0000
Message-ID: <27550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27550
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like lately we've been hit with a few bugs in nixpkgs. All of these build correctly, but pretty clearly don't work. Some examples:

- #27493
- b73a862f1777ad709b3088255d3967733549fbc9

All of these hit nixpkgs-unstable without any problem but they probably shouldn't have. My question is, what's the state of testing in Nixpkgs? Specifically, beyond the usual "it builds" mentality.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27550
