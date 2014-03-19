From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Wed, 19 Mar 2014 08:34:15 +0000
Message-ID: <1960.c38027533@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-38027533
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm proposing RestructuredText over Docbook for practical reasons to increase and encourage contributions to documentation. Wiki has a lot contributions from the community as opposed to manual, exactly for that reason: it's easy to add "docs". See also http://yannramin.com/2011/06/22/semantic-end-user-documentation-docbook-or-sphinx/

RestructuredText is implemented as finite state machine backed by regexes

In my experience, https://readthedocs.org/ (free, hosted Sphinx documentation) has raised awareness for documentation and it proved that writing documentation depends on culture and low entry point.

As far as learning curve goes: I'd say you can learn [RestructuredText primer](http://sphinx-doc.org/rest.html) in way less time than docbook, but that's hardly measured objectively.
