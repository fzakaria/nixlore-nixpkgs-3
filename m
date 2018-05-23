From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slimserver: Fix media scanning & transcoding
Date: Wed, 23 May 2018 09:05:28 +0000
Message-ID: <40778.c391275793@nixpkgs.nixlore.dev>
In-Reply-To: <40778@nixpkgs.nixlore.dev>
References: <40778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40778#issuecomment-391275793
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you fix up the commit message for e0e1adb to conform to contributing.md? (nixos/slimserver: ...)

For the backport, you should cherry pick your commits onto a branch based on release-18.03 and make a separate PR targeting that branch. :)
