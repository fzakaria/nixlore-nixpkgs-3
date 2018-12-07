From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsh: 6.18.01 -> 6.19.00
Date: Fri, 07 Dec 2018 13:12:50 +0000
Message-ID: <14583.c445228781@nixpkgs.nixlore.dev>
In-Reply-To: <14583@nixpkgs.nixlore.dev>
References: <14583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14583#issuecomment-445228781
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @timor no idea. But it would not be a good idea - there is an official csh shell at all.

I agree with the second part, but:

As far as I can tell, it is very common for linux distributions to install tcsh as the csh implementation, because it not only claims, but actually seems to be completely compatible.  I would suggest to actually create the csh link, and if someone actually wants to write a derivation for the original implementation, the conflict mechanism should take care of this.

While I don't use it myself, there is a community of linux/unix users which is used to working in a csh environment.  Under NixOS, these users have to take extra steps (besides installing tcsh into their/the system environment) to have their scripts and work-flows working again.
