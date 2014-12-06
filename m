From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests should not depend on any specific VM technology
Date: Sat, 06 Dec 2014 13:15:32 +0000
Message-ID: <5241.c65896542@nixpkgs.nixlore.dev>
In-Reply-To: <5241@nixpkgs.nixlore.dev>
References: <5241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5241#issuecomment-65896542
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me as well. Btw I would be even fine to manually specify
what virtualization to use from command line.

On Sat, Dec 6, 2014 at 12:58 PM, aragnon notifications@github.com wrote:

> I was trying to run some of the tests, which run some virtual machines
> with a virtual network automatically, but since the virtualbox module is
> already loaded, those don't work.
> 
> The way this should work is that the system should detect which
> virtualization technologies are supported on the host system (which
> _might_ be NixOS) and then it should use whatever candidate works best.
> 
> I am thinking of Xen, Virtualbox, and KVM.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5241.

## 

NixOS Linux http://nixos.org
