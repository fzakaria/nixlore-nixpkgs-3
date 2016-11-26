From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs build needs to paxmark 'mksnapshot' in order to build from source on grsec.
Date: Sat, 26 Nov 2016 05:16:40 +0000
Message-ID: <20725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20725
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise mksnapshot gets shutdown from MPROTECT.

See how Gentoo does it: https://github.com/jbergstroem/gentoo/blob/master/net-libs/nodejs/nodejs-5.3.0.ebuild#L122

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20725
