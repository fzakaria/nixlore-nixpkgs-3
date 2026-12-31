From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 01:46:02 +0000
Message-ID: <609195.c8240988076@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8240988076
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As far as i can see, feedback was given and addressed.
> > 
> 
> sorry, where? you can't just say this with no citation.

please cite what feedback that was not taken. The PR might have been merged fast, however nonetheless nobody can read minds.

> Sure, how do you ensure that these selections are anything other than fully arbitrary? `devenv` has pretty significant market capture. It's spreading `nix` to communities that would otherwise never bother to use it due to excessive complexity. This is less about whatever justification you have for including some other packages and more about why it felt reasonable to arbitrarily ship a quiet, breaking change to drop `devenv`, as a part of what is a supposedly stable release?
> (...)
> please link to those reasons? why weren't they in the *original* PR? perhaps I'm especially stupid, but they are *not* immediately evident to me here, as an avid user. perhaps you can consider me one of your "average" users that you should try to target while preparing something like a stable NixOS release.

i dont know where u pull arbitrary from, but that very PR adds short reasons why exact the choices arent arbitrary.

At the time unstable saw extended periods of blocking due to channel blocks that had no benefit. That cleanup was ovedue.

Again: Delaying security fixes, like for browsers, that might be under active exploitation because some half popular tool doesnt build is reckless and stupid. Channel blockers are for ensuring basic functionality of core components.

> That's lovely. does `nix-community` still use cachix? because as far as I'm aware, they (and most other organizations I'm aware of) still do.

Whatever nix-community is using is of no concern, and special treatment just to appease a business relation or a business is certainly a no go. 

If we would channel block for every "valuable utility" or "market capture" we'd see a channel bump every other Chrismas, if at all.
