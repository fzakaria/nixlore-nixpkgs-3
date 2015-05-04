From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual on one page, please
Date: Mon, 04 May 2015 14:15:46 +0000
Message-ID: <7607.c98724146@nixpkgs.nixlore.dev>
In-Reply-To: <7607@nixpkgs.nixlore.dev>
References: <7607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7607#issuecomment-98724146
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to hear some rationale behind single-page vs multi-page, because until now I haven't seen anybody claiming how multi-page is better than single-page, except single-page being heavy for the options chapter which can be simply separated.

So, please, anybody supporting multi-page explain why it's better.

About single-page: about every viewer has a built-in search, including the text terminals. When you search you get immediately the context, instead of parts of it. With single-page you also read part of the previous and next paragraph by just scrolling or decrypting the breadcrumbs, so you know where you are, instead of clicking back and forth.

About multi-page: cool and modern back and next buttons with isolated paragraph contents (which can be done with single-page, anyways), search bar that should be customized and made it work for the different environments (online browser, local browser, terminal), a search-index to maintain for just a bunch of pages which brings nothing to speed and it's a hassle whenever we want to change the layout of the docs. Anything else I'm missing?
