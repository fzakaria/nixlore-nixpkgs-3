From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nikola: included media directive needs micawber (Python Module)
Date: Wed, 14 Feb 2018 20:12:28 +0000
Message-ID: <33825.c365730732@nixpkgs.nixlore.dev>
In-Reply-To: <33825@nixpkgs.nixlore.dev>
References: <33825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33825#issuecomment-365730732
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh was there a general decision what should be considered optional and not set as dependency?

In this case it is needed for a built-in feature that is not usable without it.

https://getnikola.com/handbook.html#built-in-shortcodes

So the software is not fully usable and we have to provide documentation how a user could still use it.

`python.withpackages` works great, but might be a bit complicated for users who just want to `nix install nikola` and use it.
