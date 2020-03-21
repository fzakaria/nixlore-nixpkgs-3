From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Sat, 21 Mar 2020 13:46:02 +0000
Message-ID: <69130.r378919470@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#pullrequestreview-378919470
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I cannot reproduce your point about `C-z`, but I do emphasize with the want to stay as close to upstream as possible. The biggest negative from this approach is the lack of customizability through nix, but then again maybe this is not intended for the kind of user who would want that (they could easily create their own customized `vim_configurable`).

All in all I have my reservations (questionable if upstream is still active, feels a bit hacky, quite some complexity for a probably not too popular package). But you seem highly motivated to  get this in, and I think if there's one highly motivated user there are probably lots of others who haven't spoken up. So I tend towards including this. Maybe part of my reservations is also just my inherent "why would anybody want this" bias as a vim user ;)

@jonringer what do you think?
