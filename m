From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala shouldn't have a default version
Date: Sat, 20 Aug 2016 21:03:00 +0000
Message-ID: <17869.c241223552@nixpkgs.nixlore.dev>
In-Reply-To: <17869@nixpkgs.nixlore.dev>
References: <17869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17869#issuecomment-241223552
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vala version should best be specified explicitly

I'm guessing it was gnome2 vs. gnome3 conflicts. If that's the case, those should be resolved now with the removal of gnome2.

Regardless, I agree waiting for someone who actually understand Vala is best. After all, this is an issue, rather then a pull request, for a reason ;)

p.s. I'm surprised vala wasn't just baked in with the rest of gnome seeing how the whole language hangs on gobjects so they're joined at the hip...
