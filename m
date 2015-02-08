From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 12:51:51 +0000
Message-ID: <6227.c73409547@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73409547
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's always been that way. Use patchShebangs.

On Sun, Feb 8, 2015 at 1:50 PM, Peter Simons notifications@github.com
wrote:

> This may be a stupid question, but I just realized that Nix chroot
> environments (as configured by NixOS) have no /usr/bin/env path. This
> comes as a surprise to me. Has this always been this way? How are scripts
> supposed to specify a portable shebang to, say bash, without having a
> reliable path to env?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6227.

## 

NixOS Linux http://nixos.org
