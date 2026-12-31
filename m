From: "kclejeune" <kclejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 01:02:41 +0000
Message-ID: <609195.c8240046084@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8240046084
X-GitHub-Login: kclejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If devenv is broken on your channel you won't be able to update. If it blocks the channel everyone else will be unable to update.
> 
> Audacity is in there to represent Qt, same as Inkscape for GTK.

my issue here is far less with the inclusion of audacity, and more with the *audacity* (no pun intended) of excluding notable other packages that existed within a previous set of release packages that were considered stable? that's the main issue I'm looking to address here, above all else.
