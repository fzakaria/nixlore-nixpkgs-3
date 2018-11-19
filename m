From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 16:11:38 +0000
Message-ID: <50674.rc234681070@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.5e9f452385e4@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.5e9f452385e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234681070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/reviewing-contributions.xml b/doc/reviewing-contributions.xml
> @@ -17,27 +17,25 @@
> [...]
> -  <link
> -    xlink:href="https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-asc">least
> +  or the merger. Reviewing pull-requests in a timely manner and being responsive
> +  to the comments is the key to avoid this issue. GitHub provides sort filters
> +  that can be used to see the <link
> +  xlink:href="https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-desc">most
> +  recently</link> and the <link
> +  xlink:href="https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-asc">least

An alternative is to use the browser extension [refined-github](https://github.com/sindresorhus/refined-github), which does this sorting by default.
