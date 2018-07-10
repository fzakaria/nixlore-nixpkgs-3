From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] Remove binary blobs
Date: Tue, 10 Jul 2018 02:59:42 +0000
Message-ID: <43263.c403684113@nixpkgs.nixlore.dev>
In-Reply-To: <43263@nixpkgs.nixlore.dev>
References: <43263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43263#issuecomment-403684113
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintenance burden to maintain `devedition` and `beta` firefox is currently a few minutes every few days or so.
Building these firefox release channels would be a multi hour endeavour every few _days_ for these packages. I would not be able to maintain these packages any more if that was the case.

It's also worth noting that the `-bin` variants can possibly get security updates very fast while the source derivation occasionally has problems building.

I don't know about the rest of the packages in this PR but at the very least firefox and thunderbird bins should remain.
