From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ssh fails with: No user exists for uid 17342423423
Date: Sat, 13 Jul 2019 08:20:46 +0000
Message-ID: <64665.c511101702@nixpkgs.nixlore.dev>
In-Reply-To: <64665@nixpkgs.nixlore.dev>
References: <64665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64665#issuecomment-511101702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this at work where the host operating system used SSSD for authentication. If I recall correctly I had to `LD_PRELOAD` a certain library. If you think this is your issue, I can come back with the solution on Monday.
