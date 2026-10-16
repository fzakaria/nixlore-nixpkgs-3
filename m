From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 16 Oct 2026 23:18:23 +0000
Message-ID: <574920.c6226492668@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-6226492668
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016231823.1tJk1Gtn4ebEVHQYGfnsylggh6T2hPmoco-GHH0HDXw@z>

With new feature and restriction options being added to Bulwark from time to time and the existence of a relatively easy way to discover them in one file, I think we can remove the existing defaults from this module. While there is no documentation, a link to the right place in the source should be fine for users to understand them, the links just have to be updated with future versions.
I also noticed that Bulwark itself doesn’t enable all features per default, a thing we currently ignore, by enabling all listed features.

On my deployment the policy configuration now looks the same as the default docker setup
