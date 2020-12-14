From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Mon, 14 Dec 2020 10:37:19 +0000
Message-ID: <56985.c744349231@nixpkgs.nixlore.dev>
In-Reply-To: <56985@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#issuecomment-744349231
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really want to see something like this to succeed, the missing best practices around `filterSource` are a giant problem.

A composable design with mostly straightforward semantics would be amazing to have, yet for some reason it seems like it’s very hard to create.
