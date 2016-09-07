From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Wed, 07 Sep 2016 12:28:22 +0000
Message-ID: <18209.c245264815@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-245264815
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.

I've again updated the failing builds, this time without maintainers (since that doesn't work well yet).

Notes:
- virtualbox will get fixed with https://github.com/NixOS/nixpkgs/pull/17502/
- @peti added lots of Haskell packages and he'll update the failing builds once they all finish
- I'll fix `nova` and `keystone`

@therealpxc would you fix Gazebo?
@ttuegel would you fix a few QT failures?
@offlinehacker there are a few tests that you maintain failing above, would you be willing to fix them?

That should leave us with just a few dozen builds and tests.
