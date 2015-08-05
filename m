From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Wed, 05 Aug 2015 18:57:00 +0000
Message-ID: <9073.c128109605@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-128109605
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I do not see any issue for having an imperative way of setting the content, and having a declarative method which use the imperative one.

We could make this imperative method as an implementation detail.  I think having both might make sense.  The use case I am thinking of, is that some packages (gitlab?) will provide a way to setup the home directory of the user.
