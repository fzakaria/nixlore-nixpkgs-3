From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon DE: volume get's turned up to max randomly
Date: Fri, 25 Jan 2019 23:01:58 +0000
Message-ID: <54594.c457764238@nixpkgs.nixlore.dev>
In-Reply-To: <54594@nixpkgs.nixlore.dev>
References: <54594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54594#issuecomment-457764238
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seems that epiphany is the culprit since the volume gets all messed up only when epiphany is outputing something.

I think that maybe our solution is here: https://gitlab.gnome.org/GNOME/epiphany/issues/73
