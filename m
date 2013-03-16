From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc 3.x broken by glibc update
Date: Sat, 16 Mar 2013 16:26:45 +0000
Message-ID: <369.c15007560@nixpkgs.nixlore.dev>
In-Reply-To: <369@nixpkgs.nixlore.dev>
References: <369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369#issuecomment-15007560
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried and failed. I tried to get it have the siginfo_t definition (the info of incomplete type in http://hydra.nixos.org/build/4305372/nixlog/1/tail-reload), but that depends on some _POSIX_C_SOURCE definitions and more, and other things didn't go on.
No idea.
