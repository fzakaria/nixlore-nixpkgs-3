From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support bcache volumes in initrd
Date: Sat, 01 Nov 2014 19:15:10 +0000
Message-ID: <4742.c61379588@nixpkgs.nixlore.dev>
In-Reply-To: <4742@nixpkgs.nixlore.dev>
References: <4742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4742#issuecomment-61379588
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is bcache always wanted in initrd, or it's better to have a flag on whether
to enable it or not?

On Fri, Oct 31, 2014 at 2:30 PM, Nikolay Amiantov notifications@github.com
wrote:

> It would not probably be accepted upstream because they try to be
> compatible with old util-linux and no kmod.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4742#issuecomment-61259740.

## 

www.debian.org - The Universal Operating System
