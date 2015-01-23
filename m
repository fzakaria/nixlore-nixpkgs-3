From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Merge kde5
Date: Fri, 23 Jan 2015 14:32:03 +0000
Message-ID: <5786.c71200806@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786#issuecomment-71200806
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `autonix`: I'm a bit reluctant to have yet another auto-updater in Nixpkgs, since these tend to be used by only one person and make it harder for others to figure out how to update/change a package. We already have so many: gnupdate, upstream-updater, the X.org updater, the KDE 4 updater, etc.
