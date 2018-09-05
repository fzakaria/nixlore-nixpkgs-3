From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qesteidutil: Fixes build from Qt upgrade.
Date: Wed, 05 Sep 2018 07:10:13 +0000
Message-ID: <46083.c418623422@nixpkgs.nixlore.dev>
In-Reply-To: <46083@nixpkgs.nixlore.dev>
References: <46083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46083#issuecomment-418623422
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I may be overly cautious here, but after applying the patch it's not the officially released version any more, so we should even think about marking it as insecure and warning users about that.

After all it's a government-sponsored app related to electronic id cards, and users deserve to know they're not installing the official release (which unfortunately doesn't build).
