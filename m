From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 11:13:58 +0000
Message-ID: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to github and cgit -looking URLs by default,
as the changes are likely to change the patches within a few months.
For example see #1983 and http://comments.gmane.org/gmane.linux.distributions.nixos/12815

Now I'm getting the same sha256 for github's *.diff and *.patch :-)

I don't think there's anything left now that would be changed by git/cgit updates. Comments welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2570
base-commit: 30180e8a24999a96c93d20be7cba1bee6961d2c5
