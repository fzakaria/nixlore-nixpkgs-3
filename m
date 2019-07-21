From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 10:18:32 +0000
Message-ID: <60788.c513541483@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513541483
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashkitten:
> * it's not clear that you will need to set up postgresql separately

Isn't that default behaviour for most modules? There's other modules (such as `quassel`, I believe) where you need to make sure postgres is explicitly configured to make it work.

Apart from that, I don't feel this is a bad thing, especially considering that database setup is something that people are gonna have feelings about. In fact, I'd go as far as saying that it'd make me feel a bit weird if the `mastodon` module did this for me.
