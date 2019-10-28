From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Mon, 28 Oct 2019 14:18:14 +0000
Message-ID: <72126.c546967151@nixpkgs.nixlore.dev>
In-Reply-To: <72126@nixpkgs.nixlore.dev>
References: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126#issuecomment-546967151
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have nothing against tracking ESR firefox by default, but by god, breaking the `firefox` derivation on stable by default is not something that should be done. All users with firefox installed should not be hit with a security error.

It seems to me that transitioning `firefox` to an alias for `firefox-esr` and introducing a new attribute for the up-to-date version would have less impact, while keeping to the spirit of this change.
