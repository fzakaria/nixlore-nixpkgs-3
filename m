From: "bll123" <bll123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: BallroomDJ
Date: Sat, 11 Jan 2020 18:41:09 +0000
Message-ID: <77239.c573343318@nixpkgs.nixlore.dev>
In-Reply-To: <77239@nixpkgs.nixlore.dev>
References: <77239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77239#issuecomment-573343318
X-GitHub-Login: bll123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the BallroomDJ author.
I am unable to get BallroomDJ working on NixOS.
I have a binary (tclsh) built on Ubuntu 16.04.
On NixOS, the libz.so.1 dependency cannot be found.
nixos.zlib appeared to not be installed (!), but even after installing it, it can't be found.
