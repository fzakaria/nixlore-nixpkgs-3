From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gulp node package.
Date: Wed, 16 Jul 2014 22:08:17 +0000
Message-ID: <2881.c49234480@nixpkgs.nixlore.dev>
In-Reply-To: <2881@nixpkgs.nixlore.dev>
References: <2881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2881#issuecomment-49234480
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already in merge conflict state due to the vast diff that npm2nix creates each time it is run (I guess someone has already run it again on master).

IMHO, we should have a similar thing as nix-generate-from-cpan, but for node. Something that only generates the expression for a single package, and not updates all the other expressions too at the same time.
