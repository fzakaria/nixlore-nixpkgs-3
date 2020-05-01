From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Add PHP section to index
Date: Fri, 01 May 2020 16:59:20 +0000
Message-ID: <86401.c622470852@nixpkgs.nixlore.dev>
In-Reply-To: <86401@nixpkgs.nixlore.dev>
References: <86401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86401#issuecomment-622470852
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll ask upstream pandoc if there's a way around this, but I assume for now we can't namespace `.md` documentation, and need to be super careful with how we name our headings :-/

That means that we shouldn't make headings like `Overview` because someone else would probably want to have that as well. But prefixing with something like `$lang overview` should be fairly safe since it's kinda namespaced to one of the files.
