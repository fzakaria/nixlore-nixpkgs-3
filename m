From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Updates mono, fsharp and monodevelop
Date: Thu, 29 Jan 2015 11:09:36 +0000
Message-ID: <5041.c72007665@nixpkgs.nixlore.dev>
In-Reply-To: <5041@nixpkgs.nixlore.dev>
References: <5041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5041#issuecomment-72007665
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 Thanks for the info. The output is now "Build successful" (after checking in the monodevelop preferences that mono is found). However, when starting monodevelop the error message that an implementation platform can't be found persists, and pushing the Play button simply results in the project being built, but there is no output whatsoever (this is in debug mode, even with breakpoints set).

I tried the same code in monodevelop on Archlinux, and monodevelop behaves as expected. I'd be very grateful for any pointers, as I'm rather dependent on monodevelop to do work for my University. :(
