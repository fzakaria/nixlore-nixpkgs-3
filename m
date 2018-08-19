From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Sun, 19 Aug 2018 04:35:13 +0000
Message-ID: <40725.c414102902@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-414102902
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bash user.  Now that the `autojump-share` function has been removed, I'll need to make sure to source `$out/etc/profile.d/autojump.sh` on startup so that my `PROMPT_COMMAND` will be updated automatically.

How does Nix handle that?  If there are any `profile.d/*` files, do these automatically get sourced by `/etc/profile`?

I currently don't have a `/etc/profile.d/` directory, so I'm wondering how this works?  I tried to look in `nixpkgs` to figure out how `/etc/profile.d/` is handled, but I couldn't really find anything.

Will this just be handled automatically?

(Note, this is something completely different than autocompletion.)
