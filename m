From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribusUnstable: PDF import fails
Date: Wed, 17 Mar 2021 23:11:14 +0000
Message-ID: <71154.c801500600@nixpkgs.nixlore.dev>
In-Reply-To: <71154@nixpkgs.nixlore.dev>
References: <71154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71154#issuecomment-801500600
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since moved to NixOS fully, with a flake-based setup.

My nixpkgs is pinned at `github:nixos/nixpkgs/29a15e2c1f5ad64c235d78ba5e29a56fe520ad45`

scribusUnstable refers to Scribus 1.5.1

I'm still able to recreate the bug I described, and no mention of ghostscript or any PDF errors on the command line. 

If I run scribus with ghostscript included in the shell, the bug goes away.

scribus (the package, refering to Scribus 1.4.8), works as expected.
