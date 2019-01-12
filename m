From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Sat, 12 Jan 2019 12:32:03 +0000
Message-ID: <53139.c453743889@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-453743889
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the problem is that when I copy fontconfig to `$out/etc/fonts/conf.d/` in a derivation, it's just not being using.

Have you looked at the `fonts.fontconfig.confPackages` NixOS option?

> And another problem being fontconfig-penultimate somehow conflicting with config used for emojis.

This I have no idea about.
