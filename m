From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sun, 25 Jul 2021 18:12:00 +0000
Message-ID: <53901.c886238560@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-886238560
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Please, please, if someone has the time and knowledge to take this over the finish line, please do. We will apparently not get very many testers without this having landed in nixpkgs, and the value of having this built-in and easily set up is so huge.

It's something that really ought to be merged and functional by the time of the next release, because a lot of people are about to lose the option of running their systems with secure boot disabled.

Given Windows 11 has it as a requirement, any operating system which doesn't support it at all can't boot. Not without reconfiguring your BIOS at every reboot, at any rate, which I don't think many people are going to do. Personally I've been running an indev version of 11, and...

Well, it's a good upgrade. With the exception of the usual development snapshot bugs, most everything works better than on 10.

I don't expect anyone who's already using NixOS to be stopped by this, so it might not seem that important, but losing the ability to dual-boot will make it far harder to make new converts.
