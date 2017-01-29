From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Optionally) Disable PaX SOFTMODE and PT_PAX
Date: Sun, 29 Jan 2017 09:19:36 +0000
Message-ID: <22253.c275902650@nixpkgs.nixlore.dev>
In-Reply-To: <22253@nixpkgs.nixlore.dev>
References: <22253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22253#issuecomment-275902650
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems like it's not recommended to set both `PT_PAX` and `XATTR_PAX`:
> One final caveat about the two supported methods of doing PaX markings: the PaX kernel allows both PT_PAX and XATTR_PAX to be enabled, however if both features have been enabled PaX will not impose the markings unless the same flags are found in both locations. For this reason, the Hardened Project not recommend enabling both features at the same time, even for migration which is described below.
