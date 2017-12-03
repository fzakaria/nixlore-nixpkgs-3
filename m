From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.09.2253.559ebb7ed02 image, both minimal and graphical, fail installation with: `changing mode of '/nix/store/[...]-update-users-groups.pl' to 100444: Read-only file system`
Date: Sun, 03 Dec 2017 18:59:09 +0000
Message-ID: <32242.c348805609@nixpkgs.nixlore.dev>
In-Reply-To: <32242@nixpkgs.nixlore.dev>
References: <32242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32242#issuecomment-348805609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should fix the underlying problem on 17.09 as well.  Do you think it's better to have b8cc69b3 or f5b3f2c or something else?
