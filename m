From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Wed, 04 Oct 2017 21:15:44 +0000
Message-ID: <30048.c334291788@nixpkgs.nixlore.dev>
In-Reply-To: <30048@nixpkgs.nixlore.dev>
References: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048#issuecomment-334291788
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a one time operation (assuming a single gogs installation), so a cli version won't be very useful.

However, looking at `git blame` it seems that gogs behaved like that for a long time. @knedlsepp , could you launch gogs in a new directory, create a repository and see if hooks point to a nix profile or to `/nix/store`?
