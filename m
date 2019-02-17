From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Sun, 17 Feb 2019 00:08:02 +0000
Message-ID: <55886.c464401666@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-464401666
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this something we should do nixpkgs-wide? Will that avoid the warning messages?

I was thinking why these are providing the same files and why both packages are being used. For instance, do we really need openresolv or is that included unintentionally?
The priorities is a way to solve this safely, but I feel like there shouldn't be any conflicts for the base packages at all.
