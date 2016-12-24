From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sat, 24 Dec 2016 03:49:40 +0000
Message-ID: <18386.c269067510@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-269067510
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rebase of this pull request onto a modern nixpkgs master commit is almost finished.  But while testing it, I noticed that six days ago there was a change that broke 31 of the cross-compilation jobs:

https://hydra.nixos.org/eval/1314290
