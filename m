From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE versions
Date: Thu, 20 Jun 2013 08:51:18 +0000
Message-ID: <657.c19738083@nixpkgs.nixlore.dev>
In-Reply-To: <657@nixpkgs.nixlore.dev>
References: <657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/657#issuecomment-19738083
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about just changing the default?
People who want to hold on to an old version can still override things, but
I think the default should be to stick to the most recent stable release.
kde 4.7 was released over 2 years ago and support/upgrades were dropped
some 8 months later (dec 2011). I don't think anyone should be using old,
deprecated releases, but it's especially bad that new nixos users will end
up installing it if they enable kde support.

The I-don't-want-to-upgrade-right-now case should be the special case
needing a little override, not the
I-just-want-a-reasonably-modern-version-of-my-desktop-env case.

It would save me a lot of rebuilds for big things like libreoffice.
That's because I override kde to kde410 in full, to not end up with
multiple versions of kdelibs.

So please, change the default to 4.10, but keep 4.7 available.
4.8 is probably not that useful to keep around as it's close to 4.10 in
most ways.

On Thu, Jun 20, 2013 at 9:01 AM, Vladimír Čunát notifications@github.comwrote:

> 4.7 and 4.11 are special in some way?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/657#issuecomment-19734011
> .
