From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from a user account
Date: Sun, 11 Jan 2015 19:13:07 +0000
Message-ID: <5713.c69506674@nixpkgs.nixlore.dev>
In-Reply-To: <5713@nixpkgs.nixlore.dev>
References: <5713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5713#issuecomment-69506674
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably using a shell that does not honor /etc/profile.

On Sun, Jan 11, 2015 at 8:10 PM, Profpatsch notifications@github.com
wrote:

> All of this is with mutableUsers = false:
> 
> The following error is thrown:
> 
> error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
> 
> It works, once I manually set
> 
> export NIX_REMOTE=daemon
> 
> So this probably needs to be set somewhere.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5713.

## 

NixOS Linux http://nixos.org
