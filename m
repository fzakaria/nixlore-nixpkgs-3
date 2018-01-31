From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env silently collides propagated-user-env-packages
Date: Wed, 31 Jan 2018 18:24:49 +0000
Message-ID: <30775.c362024608@nixpkgs.nixlore.dev>
In-Reply-To: <30775@nixpkgs.nixlore.dev>
References: <30775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30775#issuecomment-362024608
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This explodes my plasmashell. :P :(

Fixed by removing things depending on another qt version from the user env, as advised. Not a very nice fix.
