From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Sun, 15 Mar 2015 20:37:57 +0000
Message-ID: <6768.c81229919@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-81229919
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, if chroots require root I think this can be changed to use
CLONE_NEWUSER and not require root anymore.

On Sat, Mar 14, 2015 at 3:35 PM, Michael Raskin notifications@github.com
wrote:

> We already have optional things requiring root access, like chroot builds.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-80510789.

## 

NixOS Linux http://nixos.org
