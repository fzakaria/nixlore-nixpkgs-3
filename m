From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set up Thunderbird with Gmail on one NixOS machine (but can on another one)
Date: Sat, 28 Jan 2017 21:16:32 +0000
Message-ID: <22229.c275875216@nixpkgs.nixlore.dev>
In-Reply-To: <22229@nixpkgs.nixlore.dev>
References: <22229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22229#issuecomment-275875216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it might be some impurity that surfaces on non-nixos systems.  I would perhaps try `strace` and look if it loads some code outside of nix store.
