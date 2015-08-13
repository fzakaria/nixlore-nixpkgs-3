From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unreferenced files
Date: Thu, 13 Aug 2015 17:32:56 +0000
Message-ID: <9237.c130772198@nixpkgs.nixlore.dev>
In-Reply-To: <9237@nixpkgs.nixlore.dev>
References: <9237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9237#issuecomment-130772198
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libkolab\* can be (optional) dependencies of some KDE4 PIM stuff; I'm unsure about usefulness for ~KDE5 apps. /cc maintainer @phreedom.
- openexr-ctl seems superseded by ctl that we have there.
- We have elsewhere: libgdata, tidy.
- I don't have much idea about those two ruby packages.
