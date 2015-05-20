From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attribute nodejs.interpreterName doesn't exist
Date: Wed, 20 May 2015 21:03:53 +0000
Message-ID: <7279.c104038457@nixpkgs.nixlore.dev>
In-Reply-To: <7279@nixpkgs.nixlore.dev>
References: <7279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7279#issuecomment-104038457
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong assumption, nix-env just chosen one of the derivation randomly.

On Wed, May 20, 2015 at 8:32 PM, Sebastian Jordan notifications@github.com
wrote:

> OK, I do not understand why this worked, but would be interested to know:
> 
> I noticed that the nix-env -qa worked just fine, when I was root. So I
> figured that it had something to do with the nix expressions in my users
> profile. I unsubscribed from stable and unstable-small
> 
> $ nix-channel --remove stable
> $ nix-channel --remove unstable-small
> 
> After this everything worked just fine. I always thought that the
> expressions in the several channels are self-contained and would not effect
> each other, so either I was wrong with that assumption or this is a bug.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7279#issuecomment-103987909.

## 

NixOS Linux http://nixos.org
