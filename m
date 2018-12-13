From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Thu, 13 Dec 2018 00:30:08 +0000
Message-ID: <51397.c446797011@nixpkgs.nixlore.dev>
In-Reply-To: <51397@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#issuecomment-446797011
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting here on a change I made: Yes, I'm using a `for` loop on on element, but I'm (uselessly?) pre-empting a change where other modules could be conditionally added. I don't like it too much, but otherwise it feels also weird to add only one if to the mix :/.
