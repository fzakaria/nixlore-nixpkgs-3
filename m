From: "ftrvxmtrx" <ftrvxmtrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-17.3: crypto/ssl handshake fix for empty SNI
Date: Sat, 27 Sep 2014 20:25:00 +0000
Message-ID: <4293.c57064599@nixpkgs.nixlore.dev>
In-Reply-To: <4293@nixpkgs.nixlore.dev>
References: <4293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4293#issuecomment-57064599
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu without the patch, as far as I understand, no https request to github can be made successfully. After some thought, I guess it's not really _that_ critical to get this in right now, unless many people really want this. Maybe the next release will happen soon anyway. And this patch is easy to apply individually if really needed.
We could keep this opened for now just in case, though?
