From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix xorg glx missing lib regression
Date: Tue, 24 Feb 2015 12:20:24 +0000
Message-ID: <6546.c75746696@nixpkgs.nixlore.dev>
In-Reply-To: <6546@nixpkgs.nixlore.dev>
References: <6546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6546#issuecomment-75746696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for reporting this.

Symlinks are back now, and I tried again to better group the builder code. I didn't realize it's a PR with code and not an issue until I was done :-)
