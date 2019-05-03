From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Fri, 03 May 2019 07:48:47 +0000
Message-ID: <59179.c488991117@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488991117
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not convinced of the `listen_interface_prefer_ipv6` option. […]
> 
> Yeah okay, I removed it. Like I previously said: We don't want to include every possible config in Nix.

Perfect! I think this module makes a good compromise on exposed options now.

> Thanks guys for the patience and thorough reviews :)

Dito. Good work!

From my point of view this is ready to get merged.
