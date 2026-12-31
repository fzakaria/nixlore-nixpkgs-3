From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 00:33:16 +0000
Message-ID: <609195.c8239432330@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8239432330
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231003316.DesHoO-NuDZ_Nl4Der5kqv9LOusPN6XeottbAqUWWKs@z>

If devenv is broken on your channel you won't be able to update. If it blocks the channel everyone else will be unable to update.

Audacity is in there to represent Qt, same as Inkscape for GTK.
