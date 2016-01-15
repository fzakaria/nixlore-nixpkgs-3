From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 15 Jan 2016 08:16:37 +0000
Message-ID: <12399.c171898788@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-171898788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know these commands properly, but perhaps one's supposed to use `su -l myUser` instead. That fixes the problem for me.
