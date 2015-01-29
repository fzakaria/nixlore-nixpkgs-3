From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Updates mono, fsharp and monodevelop
Date: Thu, 29 Jan 2015 08:23:23 +0000
Message-ID: <5041.c71986576@nixpkgs.nixlore.dev>
In-Reply-To: <5041@nixpkgs.nixlore.dev>
References: <5041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5041#issuecomment-71986576
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

devhell notifications@github.com writes:

> @vbgl I might, or might not be an idiot, but I'm unable to actually run a project within monodevelop. 
> 
> When running monodevelop a red circle appears on the top right of the
> status window that, when clicked on, says: "A platform service
> implementation has not been found." Pressing on the shiny Play Button
> results in the Error Console simply stating that "Build
> canceled".

I had the same issue after trying it out.
I installed mono, monodevelop and fsharp.

However, after checking preferences (in monodevelop) to see if it was
able to find mono (it was), clicking on play again did the trick for me.

No fsharp integration for monodevelop yet though :(

> Expected behavior would be that a terminal opens where the
> program run (i.e., hello world with a Console.ReadLine(); to stop it
> from closing).
> 
> I'm not very good at debugging IDEs, so if there's anything I can help
> with let me know. I very much appreciate it that you have packaged
> mono/monodevelop for NixOS ;-)
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/5041#issuecomment-71903895
