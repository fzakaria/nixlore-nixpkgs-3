From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tips for resolving https issues in containers
Date: Thu, 26 Jan 2017 23:30:43 +0000
Message-ID: <22183.c275547104@nixpkgs.nixlore.dev>
In-Reply-To: <22183@nixpkgs.nixlore.dev>
References: <22183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22183#issuecomment-275547104
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been bitten by this, so I'll appreciate a comment about this basic issue in the manual. Thanks!

But I'd recommend going the other way around and do a recommendation based on the features these packages provide, and not on possible errors. For example, something like this:

> If this container is expected to do any network interaction, it's likely that `cacert` and `iana_etc` will need to be mentioned here, as they provide CA certificates and the list of known network protocols often needed for this.
