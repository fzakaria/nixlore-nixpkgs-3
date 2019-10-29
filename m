From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages.skalibs: empty default path
Date: Tue, 29 Oct 2019 13:27:56 +0000
Message-ID: <71388.c547418950@nixpkgs.nixlore.dev>
In-Reply-To: <71388@nixpkgs.nixlore.dev>
References: <71388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71388#issuecomment-547418950
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is OfBorg supposed to have skipped Darwin?

There’s one package which doesn’t build on Darwin, then ofborg just skips the whole thing. We need support to build (nested) attrsets of derivations. I think that’s also related to `passthru.tests` cc @Ekleog
