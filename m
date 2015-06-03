From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Wed, 03 Jun 2015 18:34:02 +0000
Message-ID: <7986.c108566466@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-108566466
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I'm late to the party here, I didn't even see this PR.

I share @oxij's concern about bulk updates breaking packages in subtle ways, but I think the benefits of making all of MELPA available vastly outweigh the concern. There's always going to be cases where upgrading one package breaks another, but for that scenario we have the ability to override said package to an earlier version by specifying a different commit/hash pair.

I'd also really like to see the script that generates the json blobs added, so I can help keep the package set up to date.
