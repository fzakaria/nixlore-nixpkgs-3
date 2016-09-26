From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 21:37:07 +0000
Message-ID: <18972.rc80579254@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80579254
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,273 @@
> [...]
> +        version="5.0"
> +        xml:id="sec-reviewing-contributions">
> +
> +<title>Reviewing contributions</title>
> +
> +<para>The nixpkgs projects receives a fairly high number of contributions via github pull-requests. Reviewing and approving these is an important task and a way to contribute to the project.</para>
> +
> +<para>The high activity of nixpkgs change make any pull request that is open for long enough subject to conflicts that will require extra work from the submitter or the merger. Reviewing pull requests in a timely manner and being responsive to the comments is the key to avoid these. Github provides sort filters that can be used to see the <link xlink:href="https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-desc">most recently</link> and the <link xlink:href="https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-asc">least recently</link> updated pull-requests.</para>

s/The high activity of nixpkgs change/The high change rate of nixpkgs/
