From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 28 Jan 2019 21:25:42 +0000
Message-ID: <48762.c458307533@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#issuecomment-458307533
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every options currently decreases evaluation time for all NixOS users

I'm guessing you mean "increases" there :grinning: otherwise this would actually be a good thing.

I was not aware of this being an issue. Most of the options aren't actually required to start the service.
I could very easily move everything non-essential to [extraConfig](https://github.com/NixOS/nixpkgs/pull/48762/files#diff-4ba4604c6d6b3f719f2568075aa82683R239).

As for the solution you linked, was that a one-off or is this a pattern that is growing in popularity?
