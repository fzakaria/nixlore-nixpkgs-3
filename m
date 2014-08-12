From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Tue, 12 Aug 2014 18:04:52 +0000
Message-ID: <3545.c51952716@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-51952716
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen those bugs in debian, but I'm not sure the option carried on. As
you can see, the packages are from 2013. In my config there's no such
option.
About fedora that makes me more comfortable. @thoughtpolice any idea about
this?

On Tue, Aug 12, 2014 at 6:35 PM, bosu notifications@github.com wrote:

> Regarding Debian, the following bugs:
> 
> 682700: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=682700
> 682734: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=682734
> 730614: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=730614
> 
> claim that the option is enabled.
> 
> According to http://fedoraproject.org/wiki/Features/Checkpoint_Restore
> Fedora 19 has it also.
> 
> I have no idea regarding security implications, though.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-51940248.

## 

www.debian.org - The Universal Operating System
