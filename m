From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partition all-cabal-hashes into case-insensitive-safe components.
Date: Sat, 14 Oct 2017 13:03:05 +0000
Message-ID: <30290.c336633684@nixpkgs.nixlore.dev>
In-Reply-To: <30290@nixpkgs.nixlore.dev>
References: <30290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30290#issuecomment-336633684
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I don't know of any other projects with similar problems. Anyway this assumes things about the structure of the tarball, it could possibly be generalized but I would like to see another example or two to see how it can be done usefully.

What is the structure of the 01-index.tar.gz tarball?
