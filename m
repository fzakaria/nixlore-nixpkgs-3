From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cdrtools: Update to 3.00
Date: Tue, 17 Feb 2015 07:29:48 +0000
Message-ID: <6387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6387
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update cdrtools and unmark as broken.

Only tested building under linux. Although it should build for darwin, etc. I have no means by which to test this.

Should add a license to the package as well. It contains parts that are licensed under CDDL, GPL2 and LPGL2, what do we do in the case of multiple licenses? Note that this is a package where there has been plenty of disagreement regarding the legality of it's licensing ([package maintainers point of view](http://cdrtools.sourceforge.net/private/linux-dist.html)). Could always just mark as unfree and move on, lol.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6387
base-commit: e24004fea9173ad26deb71534ecf65da824eac00
