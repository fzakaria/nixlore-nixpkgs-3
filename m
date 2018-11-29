From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] Add premake & imake setup hook
Date: Thu, 29 Nov 2018 02:19:51 +0000
Message-ID: <51205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51205
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add setup hooks for imake & premake. Both override the default configure phase. To make everything work, I've rewritten a few packages to work with the configure phase. Some packages use imake with a configure script, so those have to be passed dontUseImakeConfigure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51205
base-commit: f9714fdceab51386f516f707b2507f8d142feeb7
