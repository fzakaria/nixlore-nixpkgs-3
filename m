From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7 fails to build recently
Date: Tue, 27 Feb 2018 01:48:57 +0000
Message-ID: <35692.c368717803@nixpkgs.nixlore.dev>
In-Reply-To: <35692@nixpkgs.nixlore.dev>
References: <35692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35692#issuecomment-368717803
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks, that makes sense. I didn't know how much "magic" the interpreter does for stuff in `shellHook`. 

So, how does one override the gcc version? was trying something like `(mysql57.override { gcc = gcc6; })` but this is plainly incorrect on trying.

I also saw some truly ancient documentation here about [overrideGCC](https://nixos.org/releases/nixpkgs/nixpkgs-0.10/release-notes/).
