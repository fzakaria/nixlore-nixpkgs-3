From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.36.1 -> 1.37.1
Date: Fri, 01 Jan 2027 14:46:55 +0000
Message-ID: <610007.r6584027376@nixpkgs.nixlore.dev>
In-Reply-To: <610007@nixpkgs.nixlore.dev>
References: <610007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610007#pullrequestreview-6584027376
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101144655.aTkDeybLiZNYqCqv6h48wcBPb-O2mcjX6PYZHinKLrY@z>

Approved.

- Diff LGTM
- Upstream diff looks harmless
- Verified that `gtk-doc` and a few revdeps (`cairo`, `glib-testing`, `gtk3`) build on `x86_64-linux`
- Spot-checked that gtk3 devdocs render fine

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
