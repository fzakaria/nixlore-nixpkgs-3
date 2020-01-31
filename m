From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Fri, 31 Jan 2020 09:23:09 +0000
Message-ID: <78810.c580654086@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-580654086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> >    expected: "sr-Latn"
> >         got: "sr"
> > ```
> 
> Could this be leakage from your environment into the test environment? What is your `i18n.defaultLocale`?

No, this output is from the NixOS test you wrote.
