From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: install completions
Date: Wed, 06 Feb 2019 08:43:44 +0000
Message-ID: <55282.c460942958@nixpkgs.nixlore.dev>
In-Reply-To: <55282@nixpkgs.nixlore.dev>
References: <55282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55282#issuecomment-460942958
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why doesn't work, I'm not a ZSH user, sorry. To add more information, I just copied the way auto-completions are implemented for `autojump` and `fd`:
- https://github.com/NixOS/nixpkgs/blob/42bdc36a84c6a6cadd70c963d172d322e48c1db0/pkgs/tools/misc/fd/default.nix#L20-L23
- https://github.com/NixOS/nixpkgs/blob/42bdc36a84c6a6cadd70c963d172d322e48c1db0/pkgs/tools/misc/autojump/default.nix#L20-L23

I assumed that completions are working for that packages, if here ZSH completions are broken, maybe are also broken for that packages?
