From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 31 Mar 2015 17:24:12 +0000
Message-ID: <4678.c88177852@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-88177852
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:tada: Yay! Thanks for the merge! @lethalman Yes, let's hope so ;)

I'm still interested why @vcunat had different results earlier. @vcunat Are you sure it was an error on your side and not something else? It seems in the course of this PR there have been instances where I didn't know how to reproduce an error because of the image that was built.

Also (maybe related), do we consider having .git (or even 'result') in the repo non-deterministic? It's only for ISO generation (right?), but it still doesn't seem right.
