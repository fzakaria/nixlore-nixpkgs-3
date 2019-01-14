From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mozo (menu editor) does not work in MATE
Date: Mon, 14 Jan 2019 13:01:22 +0000
Message-ID: <53758.c453996949@nixpkgs.nixlore.dev>
In-Reply-To: <53758@nixpkgs.nixlore.dev>
References: <53758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53758#issuecomment-453996949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Honestly none of the mate software in nixpkgs should be at 1.21 since that's a development release.
> 
> @r-ryantm strikes again! @ryantm does it support even-number-is-stable versioning?

I've reported this to ryantm and they were kind enough to blacklist mate in https://github.com/ryantm/nixpkgs-update/commit/102a469d94b5b4efcfa7768b191ebcf2322c94f8

If we could add support for this type of versioning it would help. 
Though the update script we have currently is functional.

An aside, should we downgrade back to the stable release? I'm not sure how far off 1.22 is from our next stable release, but having unstable mate in 19.03 wouldn't be so great :smile:
