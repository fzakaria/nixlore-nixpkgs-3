From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sawfish (git): New Package
Date: Sun, 15 Feb 2015 14:27:34 +0000
Message-ID: <6348.c74419385@nixpkgs.nixlore.dev>
In-Reply-To: <6348@nixpkgs.nixlore.dev>
References: <6348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6348#issuecomment-74419385
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yes, of course. I am using the git version because the "numbered release" needs a whole bunch of annoying patches. Well, the git version needs too, but it is a lot easier to work with sed commands.
Also, the numbered release is written like a monolithic piece: librep, rep-gtk and sawfish need to be installed in a same filesystem tree, something Nix doesn't like.

I even contact the Sawfish mailing list, and they were very receptive to my message! They explained the git version is more suitable to Nix (in fact they have cited Guix), and I tested it.
