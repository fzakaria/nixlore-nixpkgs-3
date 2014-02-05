From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rxvt-unicode: calculate font width correctly
Date: Wed, 05 Feb 2014 15:47:41 +0000
Message-ID: <1683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1683
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is (fairly) well known among rxvt-unicode users that its method of
calculating the width of Xft fonts is not correct. This is the Gentoo
version of the patch which corrects the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1683
base-commit: 63adcbcfc7160954540e13fc1ce9a913c5d9854a
