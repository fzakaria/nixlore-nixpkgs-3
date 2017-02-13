From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Mon, 13 Feb 2017 21:25:54 +0000
Message-ID: <22760.c279527364@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-279527364
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I broke that one, probably, though it was **after** the nixpkgs/nixos version that you list.  [Quick workaround.](https://github.com/NixOS/nixpkgs/commit/3348905cdecff53190eb011e76ab2dba5855c107#commitcomment-20850279)  I thought I have fixed it later by 31eba21d, though I might've missed something.
