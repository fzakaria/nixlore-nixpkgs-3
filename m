From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon
Date: Tue, 06 Feb 2018 15:40:06 +0000
Message-ID: <24600.c363461661@nixpkgs.nixlore.dev>
In-Reply-To: <24600@nixpkgs.nixlore.dev>
References: <24600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24600#issuecomment-363461661
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never looked into NixOS VM tests, but iirc Mastodon would be well suited for that. One could test federation and client-server-communication as you described.

This would definitely depend on a working service expression. Additionally there needs to be a way to create users from the command line (I'm sure there is) and a Mastodon CLI client ([there are some](https://github.com/ihabunek/toot)).
