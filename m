From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS usage with gutenprint should be more straightful
Date: Fri, 24 Jul 2015 11:52:18 +0000
Message-ID: <4680.c124498062@nixpkgs.nixlore.dev>
In-Reply-To: <4680@nixpkgs.nixlore.dev>
References: <4680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4680#issuecomment-124498062
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two things that tripped me:
1. No obvious way how to use gutenprint in the docs (for someone not familiar with how cups works)
   - the [wiki](https://nixos.org/wiki/Printers) helped
   - the naïve way (installing gutenprint as package) doesn’t work and it doesn’t tell you why
2. Manually generating the ppds is necessary.
   - If possible, this should be done automatically while realizing the derivation
   - Does it take too much storage?
