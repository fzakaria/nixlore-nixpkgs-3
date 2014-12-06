From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless error message in nix-build
Date: Sat, 06 Dec 2014 13:35:41 +0000
Message-ID: <5240.c65897140@nixpkgs.nixlore.dev>
In-Reply-To: <5240@nixpkgs.nixlore.dev>
References: <5240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5240#issuecomment-65897140
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message clearly points towards the fact that running nix-build inside of the nix store isn't supported. I agree that it's possible to improve that message  and if you have any specific suggestion, then I'm sure it's no big deal to make change. The assertion that the message would be "useless", however, is too strong for my taste; that's certainly no accurate characterization of the situation.

I disagree with your assertion that it would be "correct" for Nix to automatically choose a different location for the output. I very much prefer nix-build to abort with an error.
